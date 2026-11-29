# Permalist

A PostgreSQL checklist with task creation, inline title editing, completion controls, deletion and persistent ordering. The browser UI talks to validated Express JSON routes; SQL values are parameterised.

Use Node.js 22+ and PostgreSQL. Set DATABASE_URL, run npm install and npm start, and open http://127.0.0.1:3000. The server binds locally. npm test runs real HTTP/database checks only in a disposable database ending _test, using an isolated temporary schema. Dependencies are not installed on the Mac.
