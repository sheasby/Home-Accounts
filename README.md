# Home accounts

A small web app for tracking monthly payments, municipal bills, levies, prepaid electricity and municipal water across three properties.

- `index.html` – the app (static page, served by GitHub Pages)
- `config.js` – Supabase Project URL and anon key
- `schema.sql` – run once in the Supabase SQL editor to create the private `docs` table

No financial data is stored in this repository. Data lives in Supabase and is only readable by the signed-in owner (row level security).

Merging to `main` publishes the app. Open tabs compare the code they are running with the published `index.html` (on opening, on return to the tab, and every 5 minutes) and offer a refresh when it differs. There is no version number to update.
