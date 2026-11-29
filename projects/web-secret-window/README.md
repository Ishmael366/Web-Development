# Whisper Window

An Express and EJS interface to the public Secrets API, using Axios on the server. A refresh retrieves an actual anonymous secret with request timeouts and error handling; the page escapes third-party text and does not invent a fallback response. This read-only client is separate from the account-based Quiet Confessions app.

## Run locally

Use Node 22 or newer. Run `npm install` inside this folder. Read .env.example for server settings, set these in your shell, then `npm start`. The server binds to 127.0.0.1. Tests use disposable fixtures; Google sign-in and other private accounts require your own credentials and are not claimed as live-verified.

## Verify

`npm test` exercises the real implementation. No personal accounts or external writes are part of the tests.
