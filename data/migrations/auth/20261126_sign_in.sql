-- Library sign-in: users, their sessions, and the state email and OIDC
-- sign-in keep while a user signs in. These tables live in their own database
-- file, .photostructure/auth/db.sqlite3, so sync's writes to the library
-- database never make a sign-in write wait for its lock.
CREATE TABLE LibrarySignIn (
  singleton INTEGER NOT NULL PRIMARY KEY CHECK (singleton = 1),
  generation INTEGER NOT NULL DEFAULT 0,
  -- The sign-in mode whose sessions the Session table holds. When web starts
  -- in a different mode, it ends every session and records the new mode, so a
  -- switch made only through settings or the environment (which changes no
  -- revocation generation) still ends sessions. NULL: no mode recorded yet, so
  -- the first start ends any earlier sessions.
  signInMode TEXT,
  -- The configured OIDC issuer (PS_OIDC_ISSUER) the users' OIDC links were
  -- made under. When web starts OIDC sign-in with another issuer, it clears
  -- every user's link and records the new one, so a library moved to
  -- another provider admits each user again by verified email instead of
  -- refusing them as linked to another account. NULL: web has not yet started
  -- OIDC sign-in.
  oidcLinksIssuer TEXT
) STRICT;

INSERT INTO
  LibrarySignIn (singleton)
VALUES
  (1);

-- AUTOINCREMENT: a deleted user's id is never reissued, so a login that
-- verified a removed user cannot establish a session for whoever is added
-- next.
CREATE TABLE User (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  email TEXT NOT NULL UNIQUE CHECK (email = lower(trim(email))),
  role TEXT NOT NULL CHECK (role IN ('admin', 'editor', 'viewer')),
  oidcIssuer TEXT,
  oidcSubject TEXT,
  createdAt INTEGER NOT NULL,
  updatedAt INTEGER NOT NULL,
  CHECK ((oidcIssuer IS NULL) = (oidcSubject IS NULL)),
  UNIQUE (oidcIssuer, oidcSubject)
) STRICT;

-- One signed-in browser. createdAt bounds the session's absolute lifetime.
-- userId NULL means no user is bound to this session, so it admits
-- nobody: there is no implicit-admin session.
CREATE TABLE Session (
  sid TEXT NOT NULL PRIMARY KEY,
  expired INTEGER NOT NULL,
  sess TEXT NOT NULL,
  createdAt INTEGER NOT NULL,
  userId INTEGER REFERENCES User (id)
) STRICT;

CREATE INDEX Session_userId_idx ON Session (userId);

-- A code request is one submission of the sign-in page's email form
-- (views/login.ejs: the email step, or the code step's button that asks
-- again). It is not an email: a request emails a code only when it mints one.
--
-- One row per code a code request minted, whether or not its email was
-- delivered (a request that finds the user's code live adds none), so a
-- user is emailed at most 5 new codes an hour
-- (SignInCodeEmailsPerUserPerHour), not counting codes signed in with,
-- however many browsers and networks ask, and is refused a new code once 10
-- of the past day's codes were probed: entered wrongly at least once.
-- EmailSignInChallenge rows can't count them: a sign-in and a failed
-- delivery both delete those first. A code's first wrong entry sets
-- probed on its row (EmailSignInChallenge.sendId), and a sign-in deletes the
-- row of the code it used. issue() counts the past hour's rows and the past
-- day's probed ones (the userId index covers both), and deletes a batch of
-- rows older than a day (the sentAt index), and with them their codes, long
-- ended by then. A restart keeps them, unlike codes. id is AUTOINCREMENT so a
-- deleted row's id is never reissued.
CREATE TABLE EmailSignInSend (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  userId INTEGER NOT NULL REFERENCES User (id) ON DELETE CASCADE,
  sentAt INTEGER NOT NULL,
  probed INTEGER NOT NULL DEFAULT 0 CHECK (probed IN (0, 1))
) STRICT;

CREATE INDEX EmailSignInSend_userId_sentAt_probed_idx ON EmailSignInSend (userId, sentAt, probed);

CREATE INDEX EmailSignInSend_sentAt_idx ON EmailSignInSend (sentAt);

-- A user's emailed sign-in codes, one row per code. A user has at most
-- one live code: unexpired, unused, and entered wrongly fewer than 3 times
-- (EmailSignIn.ts enforces this when it mints one, not a constraint). A code
-- is emailed once, when a code request mints it. A code request while a code
-- is live emails nothing; expiresAt stays 15 minutes after the code's one
-- email. A code entry names the user by email address and is checked
-- against that user's newest row. sendId is the code's EmailSignInSend row,
-- and deleting that row a day later deletes the code. wrongAttempts counts
-- every wrong entry. A successful sign-in deletes every row for that user,
-- including a code wrong entries stopped. An ended code, expired or stopped,
-- stays until its EmailSignInSend row goes, and every entry on it fails. id
-- is AUTOINCREMENT so a late delivery failure's discard can never name a
-- newer code, and the newest row is the one with the highest id.
--
-- The row never holds the code. codeVerifier is the hex HMAC-SHA256 of
-- codeSalt, a NUL byte and the code, keyed by 32 random bytes that only the
-- web process holds, in memory, so a copy of the database yields no code.
-- codeSalt (16 random bytes, hex) keeps two codes' verifiers distinct. Web
-- startup deletes every row, and so do backup and repair sanitization.
CREATE TABLE EmailSignInChallenge (
  id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
  userId INTEGER NOT NULL REFERENCES User (id) ON DELETE CASCADE,
  sendId INTEGER NOT NULL REFERENCES EmailSignInSend (id) ON DELETE CASCADE,
  codeSalt TEXT NOT NULL,
  codeVerifier TEXT NOT NULL,
  wrongAttempts INTEGER NOT NULL DEFAULT 0,
  expiresAt INTEGER NOT NULL
) STRICT;

CREATE INDEX EmailSignInChallenge_userId_idx ON EmailSignInChallenge (userId);

CREATE INDEX EmailSignInChallenge_sendId_idx ON EmailSignInChallenge (sendId);

-- One browser's OIDC sign-in in progress: the state, nonce and PKCE verifier
-- sent to the provider, and where to go afterwards. The row holds a SHA-256
-- hash of the browser's cookie token, never the token. A callback deletes the
-- row before using it. Web startup deletes every row, and so do backup and
-- repair sanitization.
CREATE TABLE OidcSignInTransaction (
  browserTokenHash TEXT NOT NULL PRIMARY KEY,
  state TEXT NOT NULL,
  nonce TEXT NOT NULL,
  pkceVerifier TEXT NOT NULL,
  next TEXT NOT NULL,
  createdAt INTEGER NOT NULL,
  expiresAt INTEGER NOT NULL
) STRICT;

CREATE INDEX OidcSignInTransaction_expiresAt_idx ON OidcSignInTransaction (expiresAt);
