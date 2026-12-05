# SkillBridge

SkillBridge is a small, responsive skill-sharing marketplace. Browse community offers, search and filter by category, save exchange requests, and post your own skill. Offers and requests persist in your browser with local storage.

## Run it locally

1. Install Node.js 18 or newer.
2. Run `npm install` once.
3. Run `npm start` and open `http://localhost:4173`.
4. Run `npm test` to check the search and filter behavior.

The app works without a Salesforce account. Its demo data is stored in the browser and is not shared between people or devices. The Salesforce DX project scaffold remains available under `force-app` for a future org-backed version.

## Project layout

- `web/` — SkillBridge browser app and its tests
- `scripts/serve.mjs` — small local web server
- `force-app/` — Salesforce DX package directory
- `config/` — scratch org definition

## Salesforce development

The Salesforce DX scaffold requires Salesforce CLI and a development org to deploy. Common commands include `sf org login web`, `sf project deploy start`, and `sf org open`.
