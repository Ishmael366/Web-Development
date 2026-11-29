# QR Studio

A Node command-line QR generator with interactive prompts, URL validation, configurable error correction and a saved text companion. The generated PNG encodes the actual submitted HTTP(S) URL. Existing output files are preserved.

## Run locally

Use Node 22 or newer. Run `npm install` inside this folder. Read .env.example for server settings, set these in your shell, then `npm start`. The server binds to 127.0.0.1. Tests use disposable fixtures; Google sign-in and other private accounts require your own credentials and are not claimed as live-verified.

## Verify

`npm test` exercises the real implementation. No personal accounts or external writes are part of the tests.
