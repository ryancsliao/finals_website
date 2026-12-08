-- Stories We Never Told: shared storage on Supabase.
-- Paste this whole file into Supabase > SQL Editor > New query, then click Run.
-- Visitors can read and add stories and responses. Nobody can edit or delete
-- from the website; remove anything from Supabase > Table Editor.

create table if not exists public.stories (
  id text primary key,
  title text not null,
  body text not null,
  question text not null default 'What would you do?',
  options jsonb not null,
  actual int not null,
  outcome text not null,
  now_note text,
  color text check (color is null or color in ('yellow', 'pink', 'blue', 'green', 'orange')),
  created_at timestamptz not null default now()
);

create table if not exists public.responses (
  id uuid primary key default gen_random_uuid(),
  story text not null references public.stories(id) on delete cascade,
  text text not null,
  choice_label text,
  created_at timestamptz not null default now()
);

alter table public.stories enable row level security;
alter table public.responses enable row level security;

grant select, insert on public.stories, public.responses to anon;

drop policy if exists "anyone can read stories" on public.stories;
create policy "anyone can read stories" on public.stories for select to anon using (true);

drop policy if exists "anyone can add a story" on public.stories;
create policy "anyone can add a story" on public.stories for insert to anon with check (
  char_length(id) between 5 and 40
  and char_length(title) between 1 and 80
  and char_length(body) between 40 and 1500
  and char_length(question) between 1 and 120
  and jsonb_typeof(options) = 'array'
  and jsonb_array_length(options) between 2 and 3
  and actual >= 0 and actual < jsonb_array_length(options)
  and char_length(outcome) between 1 and 1200
  and coalesce(char_length(now_note), 0) <= 400
);

drop policy if exists "anyone can read responses" on public.responses;
create policy "anyone can read responses" on public.responses for select to anon using (true);

drop policy if exists "anyone can add a response" on public.responses;
create policy "anyone can add a response" on public.responses for insert to anon with check (
  char_length(text) between 3 and 600
  and coalesce(char_length(choice_label), 0) <= 120
);
