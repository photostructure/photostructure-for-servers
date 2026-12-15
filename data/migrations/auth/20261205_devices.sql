-- Mobile app pairing (docs/mobile-api.md). These tables sit beside Session
-- so ending a user's sessions, or every session, ends their device tokens in
-- the same transaction (LibraryAuthStore).
--
-- One paired phone app install, by the app's lowercase install UUID. The row
-- outlives its token: it records which user owns the deviceId, so another
-- user can never pair with it and have their uploads land in this user's
-- device folder. tokenHash is the hex SHA-256 of the device token, never the
-- token; NULL means revoked. lastUsedAt is the last request the token made,
-- for the 90-day idle limit. userId becomes NULL when the user is removed,
-- and the deviceId stays owned by nobody.
CREATE TABLE Device (
  id TEXT NOT NULL PRIMARY KEY,
  userId INTEGER REFERENCES User (id) ON DELETE SET NULL,
  name TEXT NOT NULL,
  tokenHash TEXT UNIQUE,
  createdAt INTEGER NOT NULL,
  lastUsedAt INTEGER NOT NULL
) STRICT;

CREATE INDEX Device_userId_idx ON Device (userId);

-- A user's unused pairing code (the QR code), at most one per user: a new
-- one replaces it. secretHash is the hex SHA-256 of the pairing secret. An
-- exchange deletes the row in the transaction that creates the token.
CREATE TABLE DevicePairing (
  id TEXT NOT NULL PRIMARY KEY,
  userId INTEGER NOT NULL UNIQUE REFERENCES User (id) ON DELETE CASCADE,
  secretHash TEXT NOT NULL,
  expiresAt INTEGER NOT NULL
) STRICT;

-- A web view session made with a device token
-- (POST /api/devices/web-session) names its device, so revoking the device
-- ends it, and logging out of it revokes the device.
ALTER TABLE Session
ADD COLUMN deviceId TEXT REFERENCES Device (id);

CREATE INDEX Session_deviceId_idx ON Session (deviceId);
