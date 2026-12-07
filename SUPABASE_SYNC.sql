-- Lila Music: sincronización privada de biblioteca por usuario
-- Ejecuta este script en Supabase > SQL Editor > New query > Run.

create table if not exists public.lila_user_library (
  user_id uuid primary key references auth.users(id) on delete cascade,
  library jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.lila_user_library enable row level security;

drop policy if exists "Users can read their own Lila library" on public.lila_user_library;
create policy "Users can read their own Lila library"
on public.lila_user_library
for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert their own Lila library" on public.lila_user_library;
create policy "Users can insert their own Lila library"
on public.lila_user_library
for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own Lila library" on public.lila_user_library;
create policy "Users can update their own Lila library"
on public.lila_user_library
for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- No habilites acceso público ni crees políticas para anon.
