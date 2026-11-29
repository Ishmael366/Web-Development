# The Archive

An Express middleware exercise with a password-protected archive, server-side sessions, request validation, CSRF protection and rate-limited access attempts. This shared-password local exercise is separate from the full account-based Secrets application.

## Run locally

Use Node 22 or newer. Run `npm install` inside this folder. Read .env.example for server settings, set these in your shell, then `npm start`. The server binds to 127.0.0.1. Tests use disposable fixtures; Google sign-in and other private accounts require your own credentials and are not claimed as live-verified.

## Verify

`npm test` exercises the real implementation. No personal accounts or external writes are part of the tests.
