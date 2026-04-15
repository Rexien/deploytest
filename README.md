# HNG DevOps Stage 1 API

A minimalist Node.js API built as part of the HNG DevOps track, Stage 1.

## How to Run Locally

1. Clone the repository.
2. Ensure you have Node.js installed.
3. Install dependencies:
   ```bash
   npm install
   ```
4. Start the server:
   ```bash
   npm start
   ```
   The API will be available at `http://localhost:3000`.

## Endpoints Provided

- `GET /` : Returns `{ "message": "API is running" }`
- `GET /health` : Returns `{ "message": "healthy" }`
- `GET /me` : Returns user details in JSON format.

## Live Deployment

- **Base URL:** [http://zamij.duckdns.org](http://zamij.duckdns.org)
- **Framework:** Node.js / Express
- **Server:** Ubuntu running Nginx as a reverse proxy, keeping the app alive with `pm2`.
