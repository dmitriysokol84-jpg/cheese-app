-- Выполните это в Supabase: раздел "SQL Editor" → вставить → Run

create table if not exists recipes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users not null,
  name text not null,
  tag text,
  time text,
  "yieldTxt" text,
  desc text,
  ingredients jsonb default '[]',
  steps jsonb default '[]',
  stages jsonb default '[]',
  created_at timestamptz default now()
);
alter table recipes enable row level security;

create policy "Users can view own recipes" on recipes
  for select using (auth.uid() = user_id);
create policy "Users can insert own recipes" on recipes
  for insert with check (auth.uid() = user_id);
create policy "Users can delete own recipes" on recipes
  for delete using (auth.uid() = user_id);
create policy "Users can update own recipes" on recipes
  for update using (auth.uid() = user_id);

create table if not exists journal (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users not null,
  name text,
  stars int,
  notes text,
  created_at timestamptz default now()
);
alter table journal enable row level security;

create policy "Users can view own journal" on journal
  for select using (auth.uid() = user_id);
create policy "Users can insert own journal" on journal
  for insert with check (auth.uid() = user_id);
create policy "Users can delete own journal" on journal
  for delete using (auth.uid() = user_id);
create policy "Users can update own journal" on journal
  for update using (auth.uid() = user_id);
