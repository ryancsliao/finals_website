-- Stories We Never Told: remove the length limits on new stories.
-- Paste into Supabase > SQL Editor > New query, then click Run. Safe to run more than once.
-- Stories still need a title, situation, question and outcome, and 2 or 3 choices.

drop policy if exists "anyone can add a story" on public.stories;
create policy "anyone can add a story" on public.stories for insert to anon with check (
  char_length(title) > 0
  and char_length(body) > 0
  and char_length(question) > 0
  and char_length(outcome) > 0
  and jsonb_typeof(options) = 'array'
  and jsonb_array_length(options) between 2 and 3
  and actual >= 0 and actual < jsonb_array_length(options)
);
