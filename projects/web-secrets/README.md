# Quiet Confessions

A PostgreSQL-backed anonymous confessions application with email/password registration, salted password hashes, server-side sessions, Google OpenID Connect sign-in, account-owned editing and deletion, and a public feed that omits account identities. Google credentials stay on the server; live Google consent requires your own configured app.

## Run locally

Use Node 22 or newer. Run `npm install` inside this folder. Create a disposable PostgreSQL database ending `_test` for `npm test`. Set DATABASE_URL to your own application database for normal use. Read .env.example for server settings, set these in your shell, then `npm start`. The server binds to 127.0.0.1. Tests use disposable fixtures; Google sign-in and other private accounts require your own credentials and are not claimed as live-verified.

## Verify

`npm test` exercises the real implementation. No personal accounts or external writes are part of the tests.
