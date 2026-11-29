# Shared Horizons

A PostgreSQL travel tracker with a real Natural Earth world map, country selection, persistent visited places and removal. Family members have independent visit lists and map colours, with relational user/country records.

Use Node.js 22+, PostgreSQL and the packages in package.json. Set DATABASE_URL, run npm install, then npm start. Open http://127.0.0.1:3000. On an empty database the country catalogue is populated from world-atlas; the browser uses the same small-scale map. Internet access is required for the initial catalogue and map geometry. No account, paid mapping key or location permission is needed.

npm test checks the real PostgreSQL and HTTP lifecycle when DATABASE_URL points to a disposable database ending _test. Tests isolate their own temporary schema. This is a local personal/family tool, not an authenticated public travel service. Source and dependency verification are recorded separately.

Map data: Natural Earth (public domain), packaged by world-atlas (ISC). Projection and topology libraries are loaded through browser modules; their notices are preserved by their distributions.
