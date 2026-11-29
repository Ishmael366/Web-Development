# After Hours

Independently authored bootcamp practice implementation. No instructor source or downloaded assets included.

## Run

With Node.js 22 or later, run `node server.mjs`, then open http://127.0.0.1:3000. No packages are needed for this server. Data is saved in `data/items.json` (except the stateless name generator). Each folder is independent.

The optional Express adapter uses `npm install` followed by `npm run start:express`. Packages were not installed on this Mac, so that adapter has not been integration-tested.

## Behavior and limits

Loopback-only server, bounded input, escaped HTML, generated IDs, serialized atomic file replacement, and same-origin mutation checks. This is a single-user local project; it has no account authentication and must not be exposed as a public multi-user service. No external messages, purchases or uploads occur.

## Verification

See the batch results for actual HTTP and persistence checks. A successful dependency-free server test does not certify the Express integration or completion of the current course assignment.

## EJS edition

`npm install` then `npm run start:express` runs the same naming model through Express and EJS, with a shared header/footer, escaped dynamic values, GET/POST handlers and invalid-genre feedback. `npm test` verifies the real renderer.
