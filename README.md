# Stories We Never Told

An interactive community storytelling prototype. College students anonymously share a moment where they faced a decision: a missed chance, a hard choice, or something they never said. Readers decide what they would have done **before** they find out what the storyteller actually did. Then they can leave advice or their own perspective.

## Features
- Browse stories as sealed letters, with search and category filters
- A decision point on every story: pick your answer, then see the storyteller's real choice and outcome
- Anonymous responses and advice after the reveal
- An anonymous submission form (situation, 2 to 4 choices, what happened, a note to your past self)
- Mobile friendly, light and dark mode

## Running it
It's a single static file, `index.html`. Open it in a browser, or host it with GitHub Pages (Settings → Pages → deploy from the `main` branch).

## Data and storage
- **On Claude (the shared version):** stories, choices and responses are stored in shared storage, so everyone sees the same collection.
- **Anywhere else (GitHub Pages, opening the file locally):** the page runs in **demo mode**. It includes four sample stories, and anything a visitor adds is saved only in their own browser (localStorage). For a shared collection outside Claude, connect a backend such as Firebase or Supabase. The storage calls in the script are the only part that would need to change.

The four sample stories are illustrative and are labeled as samples on the site.
