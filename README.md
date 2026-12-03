# Stories We Never Told

An interactive community storytelling project. College students anonymously share a moment where they faced a decision: a missed chance, a hard choice, or something they never said. Readers decide what they would have done **before** they find out what the storyteller actually did. Then they can leave advice or their own perspective.

## Features
- Browse stories as sealed letters, with search and category filters
- A decision point on every story: pick your answer, then see the storyteller's real choice and outcome
- Anonymous responses and advice after the reveal
- An anonymous submission form (situation, 2 or 3 choices, what happened, a note to your past self)
- Mobile friendly, light and dark mode

## Running it
It's a single static file, `index.html`. Open it in a browser, or host it with GitHub Pages (Settings → Pages → deploy from the `main` branch).

## Data and storage
- **On Claude:** stories and responses use Claude's shared storage.
- **On GitHub Pages with Supabase (recommended for a public link):** run `supabase-setup.sql` in your Supabase project's SQL Editor, then put your Project URL and publishable (anon) key into `SUPABASE_URL` and `SUPABASE_KEY` near the top of the script in `index.html`. Anyone with the link can then read and post, and everything stays up for everyone. To remove a story or response, delete its row in Supabase's Table Editor.
- **Without Supabase settings:** the page shows four starter stories, and anything a visitor adds is saved only in their own browser.
