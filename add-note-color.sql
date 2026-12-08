-- Stories We Never Told: let storytellers pick their sticky note color.
-- Paste into Supabase > SQL Editor > New query, then click Run. Safe to run more than once.

alter table public.stories add column if not exists color text;

alter table public.stories drop constraint if exists stories_color_check;
alter table public.stories add constraint stories_color_check
  check (color is null or color in ('yellow', 'pink', 'blue', 'green', 'orange', 'purple'));
