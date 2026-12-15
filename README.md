<img alt="PhotoStructure" src="https://photostructure.com/img/logo-horizontal-black-on-white-800w.png" width=400>

Welcome to your new home for all your photos and videos!

## Prerequisites

PhotoStructure for Servers requires:

- a 64-bit Intel or AMD (x64) CPU, or a 64-bit ARM (arm64) CPU on Linux or macOS
- At least Ubuntu LTS 22.04, macOS Sequoia (15), or Windows 11

The standalone Node edition requires Node.js 24 or newer. Docker includes its
own compatible Node runtime.

If you choose email or OIDC sign-in (see below) for a network-accessible
deployment, Docker included, first set `PS_EXTERNAL_ORIGIN` to the exact origin
used in your browser: scheme, hostname, and non-default port, such as
`https://photos.example.com` or `http://nas.example.com:1787`. Do not include a
path. The `none` mode, which serves the library without sign-in, needs no
external origin, as releases before sign-in did.

If you use a reverse proxy with email or OIDC sign-in, replace any
`PS_TRUST_PROXY=true` or `1` configuration with `loopback` for a proxy on
localhost or the explicit trusted proxy subnet(s); in `none` mode those values
keep working. Use `false` when no proxy is trusted. An
invalid external origin, a missing one with email or OIDC sign-in, a
`PS_TRUST_PROXY` value Express cannot parse such as `0.0.0.0/0`, or a
trust-all proxy setting under email or OIDC sign-in, pauses application access
until corrected. Put these
values in your deployment configuration before restarting; recreate a Docker
container when changing its environment. The proxy must preserve the public
`Host` and browser `Origin` headers and send `X-Forwarded-Proto` matching the
external origin's scheme (`https` when the proxy terminates TLS). PhotoStructure
honors that protocol header only from a configured trusted proxy.

PhotoStructure pauses access to a library until its owner chooses how people
sign in, with the commands below or `PS_AUTH_MODE`: emailed codes, an OpenID
Connect provider, or `none`, which serves the library without sign-in, as
releases before sign-in did. This applies to libraries from earlier releases
too.

On a Node installation, configure access locally. Create or select the
directory that will hold the library, then choose how people sign in:

- `photostructure auth set-email --admin-email "<your address>" --library /path/to/library`
  emails each user a one-time sign-in code. Add the outgoing mail server
  with `--smtp-host` and `--from-address`, plus `--smtp-port`,
  `--smtp-security`, `--smtp-user`, `--smtp-password` and `--from-name` as
  your server needs, or set the matching `PS_EMAIL_*` settings instead.
  To read the password from a file, set `PS_EMAIL_SMTP_PASSWORD_FILE` to the
  [password file's path](https://photostructure.com/guide/environment-variables/#secret-files).
- `photostructure auth set-oidc --admin-email "<your address>" --library /path/to/library`
  signs users in with an OpenID Connect provider. Add `--oidc-issuer`,
  `--oidc-client-id` and `--oidc-client-secret`, or set `PS_OIDC_ISSUER`,
  `PS_OIDC_CLIENT_ID` and `PS_OIDC_CLIENT_SECRET` instead.
  To read the client secret from a file, set `PS_OIDC_CLIENT_SECRET_FILE` to the
  [secret file's path](https://photostructure.com/guide/environment-variables/#secret-files).
- `photostructure auth set-none --library /path/to/library` serves the library
  without sign-in: every device that can reach PhotoStructure is an Admin,
  with no browser Host or Origin checks (on Docker, usually the whole
  network). It is also how to turn email or OIDC sign-in off again; the users
  are kept for later.

The options save the mail server or provider with the library, in its
`.photostructure/settings.toml`, which by default becomes readable only by
its owner once it holds the SMTP password or OIDC client secret (see the
`restrictSettingsFileAccess` setting); a rerun changes only the options
it names. To keep a password or client secret
off the command line, pass `-` as its value and send it on stdin. `set-email`
and `set-oidc` add that address as the library's first Admin. Start
or restart PhotoStructure afterward and continue setup at
`http://127.0.0.1:1787` with the default local configuration, or at your
configured external origin.

For email or OIDC sign-in in Docker, set the origin and proxy configuration
above before recreating the container. Then configure access in that running
container and restart it; the `auth` commands do not require another
recreation.

For initial Docker setup, set `PS_AUTH_MODE` to `email`, `oidc` or `none` in
the container's environment. A compose file that later loses `PS_AUTH_MODE`
pauses access again instead of opening the library to every device. For
`email` or `oidc`, also
set `PS_AUTH_ADMIN_EMAIL` to the first Admin's address, and the mail server
(`PS_EMAIL_*`) or OIDC provider (`PS_OIDC_*`) settings above. The first start
with an empty user list adds `PS_AUTH_ADMIN_EMAIL` as an Admin; later starts
never add or change users from the environment.

To choose instead from a running container, replace `CONTAINER_NAME` with its
name and run:

```sh
docker exec CONTAINER_NAME /opt/photostructure/docker-entrypoint.sh auth set-email --admin-email "<your address>"
docker restart CONTAINER_NAME
```

Use `auth set-oidc` or `auth set-none` the same way. Use the entrypoint shown
above so the library database and cookie-signing secret belong to the
configured container user.

In `none` mode only another site's changes are refused. `PS_NO_NETWORK=true`
pauses email and OIDC sign-in, because it blocks the mail server and OIDC
provider too.

The library database owns its users, login sessions, and their revocation
generation. Deployment configuration stores the cookie-signing secret and the
mail server or OIDC provider settings. PhotoStructure's timestamped historical
backups omit sessions and carry a newly randomized revocation generation.
Repair, dump, and recovery also clear sessions and randomize that generation
before exposing the recovered database, so browsers must sign in again. Users
and their roles remain in these backups.

An arbitrary filesystem snapshot of the live database can include live sessions
and their generation. PhotoStructure cannot make such an out-of-band snapshot
rollback-proof while all session authority lives in that same database. Use the
supported backup and recovery paths when session invalidation must be preserved.

PhotoStructure for Docker does not support Windows hosts, including Docker
Desktop. On Windows, use PhotoStructure for Node.js or PhotoStructure for
Desktops.

## Instructions

1. Read and accept the [end-user license agreement](https://photostructure.com/eula), then

2. Follow the instructions for [Docker](https://photostructure.com/server/photostructure-for-docker/) or [Node.js](https://photostructure.com/server/photostructure-for-node/).

3. Check out the [user guide](https://photostructure.com/user-guide/) for tips on how to use PhotoStructure and get the most out of it.

4. Check out the [release notes](https://photostructure.com/release-notes/) to see what's new in each version.

## Join us!

Visit the [PhotoStructure forum](https://forum.photostructure.com) and [Discord](https://photostructure.com/go/discord) for product support, release announcements, and discuss new features.
