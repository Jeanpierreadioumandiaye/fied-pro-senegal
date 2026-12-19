-- Schéma initial : à auditer et compléter avant production.
create extension if not exists pgcrypto;
create table public.candidates (
 id uuid primary key default gen_random_uuid(),
 full_name text not null,
 phone text not null,
 email text,
 region text not null,
 experience text,
 status text not null default 'pending' check(status in ('pending','payment_review','eligible','certified','rejected')),
 created_at timestamptz not null default now()
);
create table public.payments (
 id uuid primary key default gen_random_uuid(),
 candidate_id uuid not null references public.candidates(id) on delete cascade,
 provider text not null default 'wave',
 transaction_reference text,
 amount_xof integer not null check(amount_xof>0),
 status text not null default 'pending' check(status in ('pending','confirmed','rejected')),
 verified_at timestamptz,
 created_at timestamptz not null default now()
);
create table public.exam_questions (
 id uuid primary key default gen_random_uuid(),
 question text not null,
 options jsonb not null,
 correct_option integer not null,
 explanation text,
 is_active boolean not null default true
);
create table public.exam_attempts (
 id uuid primary key default gen_random_uuid(),
 candidate_id uuid not null references public.candidates(id) on delete cascade,
 score numeric(5,2) not null,
 total_questions integer not null,
 passed boolean not null,
 started_at timestamptz not null,
 submitted_at timestamptz not null default now()
);
create table public.certifications (
 id uuid primary key default gen_random_uuid(),
 candidate_id uuid not null unique references public.candidates(id) on delete cascade,
 certificate_number text not null unique,
 score numeric(5,2) not null,
 issued_at timestamptz not null default now(),
 revoked_at timestamptz
);
alter table public.candidates enable row level security;
alter table public.payments enable row level security;
alter table public.exam_questions enable row level security;
alter table public.exam_attempts enable row level security;
alter table public.certifications enable row level security;
-- Aucune policy publique n'est créée volontairement : ajouter des règles strictes
-- et des fonctions serveur avant toute collecte réelle. Ne pas exposer service_role.
