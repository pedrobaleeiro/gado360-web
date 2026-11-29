-- Esquema inicial de referência para o Gado360.
-- Revise e aplique em um projeto Supabase próprio após instalar o Supabase CLI.
create extension if not exists pgcrypto;

create table if not exists public.organizations (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  created_at timestamptz not null default now()
);
create table if not exists public.memberships (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null check (role in ('owner','admin','manager','field_operator','vet_technician','viewer')),
  created_at timestamptz not null default now(),
  unique (organization_id,user_id)
);
create table if not exists public.farms (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  name text not null,
  area_hectares numeric(12,2),
  created_at timestamptz not null default now()
);
create table if not exists public.lots (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  farm_id uuid not null references public.farms(id) on delete cascade,
  name text not null,
  purpose text not null check (purpose in ('cria','recria','engorda','matrizes')),
  created_at timestamptz not null default now()
);
create table if not exists public.animals (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  farm_id uuid not null references public.farms(id) on delete cascade,
  lot_id uuid references public.lots(id) on delete set null,
  tag text not null,
  electronic_id text,
  name text,
  species text not null default 'Bovino',
  breed text,
  category text,
  sex text check (sex in ('Fêmea','Macho')),
  birth_date date,
  inventory_status text not null default 'active' check (inventory_status in ('active','sold','transferred','written_off')),
  created_at timestamptz not null default now(),
  unique (farm_id,tag)
);
create table if not exists public.weighings (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  farm_id uuid not null references public.farms(id) on delete cascade,
  animal_id uuid not null references public.animals(id) on delete restrict,
  measured_at date not null,
  weight_kg numeric(10,2) not null check (weight_kg > 0),
  source text not null default 'manual',
  created_by uuid references auth.users(id),
  idempotency_key uuid not null default gen_random_uuid() unique,
  created_at timestamptz not null default now()
);
create table if not exists public.activities (
  id uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  farm_id uuid not null references public.farms(id) on delete cascade,
  title text not null,
  activity_type text not null,
  description text,
  scheduled_for date not null,
  status text not null default 'planned' check (status in ('planned','completed','cancelled')),
  created_by uuid references auth.users(id),
  created_at timestamptz not null default now()
);

create index if not exists animals_org_farm_idx on public.animals(organization_id,farm_id);
create index if not exists animals_tag_idx on public.animals(farm_id,tag);
create index if not exists weighings_animal_date_idx on public.weighings(animal_id,measured_at desc);
create index if not exists activities_farm_date_idx on public.activities(farm_id,scheduled_for);

create or replace function public.is_org_member(target_org uuid)
returns boolean language sql stable security invoker set search_path = '' as $$
  select exists (
    select 1 from public.memberships m
    where m.organization_id = target_org and m.user_id = (select auth.uid())
  );
$$;

alter table public.organizations enable row level security;
alter table public.memberships enable row level security;
alter table public.farms enable row level security;
alter table public.lots enable row level security;
alter table public.animals enable row level security;
alter table public.weighings enable row level security;
alter table public.activities enable row level security;

create policy "members read own memberships" on public.memberships for select to authenticated using (user_id = (select auth.uid()));
create policy "members read organizations" on public.organizations for select to authenticated using (public.is_org_member(id));
create policy "members read farms" on public.farms for select to authenticated using (public.is_org_member(organization_id));
create policy "members create farms" on public.farms for insert to authenticated with check (public.is_org_member(organization_id));
create policy "members read lots" on public.lots for select to authenticated using (public.is_org_member(organization_id));
create policy "members manage lots" on public.lots for all to authenticated using (public.is_org_member(organization_id)) with check (public.is_org_member(organization_id));
create policy "members read animals" on public.animals for select to authenticated using (public.is_org_member(organization_id));
create policy "members manage animals" on public.animals for all to authenticated using (public.is_org_member(organization_id)) with check (public.is_org_member(organization_id));
create policy "members read weighings" on public.weighings for select to authenticated using (public.is_org_member(organization_id));
create policy "members manage weighings" on public.weighings for all to authenticated using (public.is_org_member(organization_id)) with check (public.is_org_member(organization_id));
create policy "members read activities" on public.activities for select to authenticated using (public.is_org_member(organization_id));
create policy "members manage activities" on public.activities for all to authenticated using (public.is_org_member(organization_id)) with check (public.is_org_member(organization_id));
