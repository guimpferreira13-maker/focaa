-- Corre isto no Supabase: o teu projeto -> SQL Editor -> New query -> colar e "Run"

-- Tabela de disciplinas
create table subjects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade not null,
  name text not null,
  color text not null default '#3b82f6',
  created_at timestamptz default now()
);

-- Tabela de blocos de horario (sessoes de estudo)
create table study_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade not null,
  subject_id uuid references subjects(id) on delete cascade not null,
  day_of_week int not null check (day_of_week between 0 and 6), -- 0 = domingo
  start_time time not null,
  end_time time not null,
  created_at timestamptz default now()
);

-- Segurança: cada utilizador so ve e edita os seus proprios dados
alter table subjects enable row level security;
alter table study_sessions enable row level security;

create policy "utilizadores veem as suas disciplinas"
  on subjects for select using (auth.uid() = user_id);
create policy "utilizadores criam as suas disciplinas"
  on subjects for insert with check (auth.uid() = user_id);
create policy "utilizadores editam as suas disciplinas"
  on subjects for update using (auth.uid() = user_id);
create policy "utilizadores apagam as suas disciplinas"
  on subjects for delete using (auth.uid() = user_id);

create policy "utilizadores veem as suas sessoes"
  on study_sessions for select using (auth.uid() = user_id);
create policy "utilizadores criam as suas sessoes"
  on study_sessions for insert with check (auth.uid() = user_id);
create policy "utilizadores editam as suas sessoes"
  on study_sessions for update using (auth.uid() = user_id);
create policy "utilizadores apagam as suas sessoes"
  on study_sessions for delete using (auth.uid() = user_id);
