-- Home accounts: one private table of JSON documents per user
create table if not exists public.docs (
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  path text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (owner, path)
);
alter table public.docs enable row level security;
create policy "own docs select" on public.docs for select to authenticated using (owner = auth.uid());
create policy "own docs insert" on public.docs for insert to authenticated with check (owner = auth.uid());
create policy "own docs update" on public.docs for update to authenticated using (owner = auth.uid()) with check (owner = auth.uid());
create policy "own docs delete" on public.docs for delete to authenticated using (owner = auth.uid());
revoke all on public.docs from anon;
