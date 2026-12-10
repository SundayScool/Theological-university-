-- Run in Supabase SQL Editor. Authenticated users own their progress and notes.
create extension if not exists pgcrypto;
create table public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text,
 program text not null default 'Systematic Theology',
 orientation text not null default 'Ecumenical',
 pace text not null default 'Self-paced',
 placement text not null default 'Associate-level foundations',
 created_at timestamptz not null default now()
);
create table public.courses (
 id text primary key,
 title text not null,
 description text not null,
 stage text not null default 'associate',
 sequence integer not null,
 published boolean not null default false
);
create table public.modules (
 id uuid primary key default gen_random_uuid(),
 course_id text not null references public.courses(id) on delete cascade,
 title text not null,
 sequence integer not null,
 lecture_md text,
 reading_list jsonb not null default '[]'::jsonb,
 assessment jsonb not null default '{}'::jsonb,
 unique(course_id,sequence)
);
create table public.progress (
 user_id uuid not null references auth.users(id) on delete cascade,
 module_id uuid not null references public.modules(id) on delete cascade,
 completed boolean not null default false,
 score numeric,
 notes text,
 updated_at timestamptz not null default now(),
 primary key(user_id,module_id)
);
create table public.research_notes (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 title text not null,
 body text not null default '',
 citation jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.progress enable row level security;
alter table public.research_notes enable row level security;
create policy "profile owner read" on public.profiles for select using (auth.uid()=id);
create policy "profile owner insert" on public.profiles for insert with check (auth.uid()=id);
create policy "profile owner update" on public.profiles for update using (auth.uid()=id);
create policy "own progress" on public.progress for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
create policy "own notes" on public.research_notes for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
alter table public.courses enable row level security;
alter table public.modules enable row level security;
create policy "published courses visible" on public.courses for select using (published=true);
create policy "modules for published courses" on public.modules for select using (exists(select 1 from public.courses c where c.id=course_id and c.published=true));
insert into public.courses(id,title,description,stage,sequence,published) values
('THF-101','Foundations of Christian Theology','The language, sources, practices, and organizing questions of theology.','associate',1,false),
('BIB-110','Reading Scripture: An Introduction','Biblical literacy, context, genre, and responsible interpretation.','associate',2,false),
('HIS-120','The Christian Story','A survey of Christian history, councils, traditions, and movements.','associate',3,false)
on conflict(id) do nothing;
