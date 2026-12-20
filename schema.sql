create table tickets(
 id uuid primary key default gen_random_uuid(),
 machine text not null,
 type text not null default 'bd' check (type in ('bd','pm')),
 reason text not null,
 reporter text not null,
 status text not null default 'prog' check (status in ('open','prog','done')),
 t_report timestamptz not null default now(),
 t_start timestamptz,
 t_done timestamptz,
 engineer text,
 helpers text[] not null default '{}',
 need_help boolean not null default false,
 fix text,
 created_by text default (auth.jwt()->>'email'),
 created_at timestamptz not null default now()
);
alter table tickets enable row level security;
create policy "read" on tickets for select to authenticated using (true);
create policy "insert" on tickets for insert to authenticated with check (true);
create policy "update" on tickets for update to authenticated using (true);
alter publication supabase_realtime add table tickets;
