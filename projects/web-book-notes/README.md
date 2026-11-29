# Reading Room

A PostgreSQL-backed reading journal with book creation, rating, review notes, date validation, sorting, editing and deletion. Independently authored for the book-notes project type.

Run with Node.js 22+, PostgreSQL, and the Express and pg packages in package.json. Set DATABASE_URL in your environment, run npm install, then npm start. The server binds only to 127.0.0.1:3000 and initializes schema.sql. No credentials are committed. This is a local single-user app; do not expose it publicly without adding accounts, HTTPS and access control.

npm test runs domain checks; the PostgreSQL integration test runs only with DATABASE_URL configured. No dependencies or PostgreSQL server were installed on this Mac. Actual PostgreSQL CRUD checks passed on GitHub Actions: https://github.com/Ishmael366/Web-Development/actions/runs/46317055383. The Express interface still needs browser integration testing.
