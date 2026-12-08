-- StudyFlow: armazenamento por usuário (plano gratuito do Supabase é suficiente).
-- Cada módulo guarda seus dados como um documento JSON por usuário. RLS: cada pessoa acessa só os próprios.
create table if not exists public.user_docs (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  key text not null check (char_length(key) <= 200 and key like 'sf\_%'),
  value jsonb not null check (pg_column_size(value) < 1000000),
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);
alter table public.user_docs enable row level security;
create policy "user_docs_own" on public.user_docs
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
