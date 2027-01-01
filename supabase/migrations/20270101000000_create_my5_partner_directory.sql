-- MY5 Encontro: curated public partner directory.
-- Source records are imported as pending_review and are never public until verified.
create table public.partner_categories (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9-]+$'),
  name text not null,
  description text not null default '',
  sort_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.partner_directory (
  id uuid primary key default gen_random_uuid(),
  display_name text not null check (char_length(btrim(display_name)) between 2 and 160),
  category_slug text not null references public.partner_categories(slug),
  municipality text,
  state_code char(2),
  cnae_code text,
  source_name text not null default 'Afro Local',
  source_registry_status text not null default 'active_code_02',
  verification_status text not null default 'pending_review'
    check (verification_status in ('pending_review','verified','rejected','stale')),
  is_published boolean not null default false,
  public_website text,
  public_phone text,
  public_email text,
  source_checked_at timestamptz not null default now(),
  reviewed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (state_code is null or state_code ~ '^[A-Z]{2}$'),
  check (public_website is null or public_website ~ '^https?://'),
  check (is_published = false or verification_status = 'verified')
);

create index partner_directory_public_lookup_idx
  on public.partner_directory (category_slug, state_code, municipality)
  where is_published = true;
create index partner_directory_review_queue_idx
  on public.partner_directory (verification_status, source_checked_at desc)
  where is_published = false;

alter table public.partner_categories enable row level security;
alter table public.partner_directory enable row level security;

create policy "partner categories are publicly readable when active"
  on public.partner_categories for select to anon, authenticated
  using (is_active = true);
create policy "published partner directory is publicly readable"
  on public.partner_directory for select to anon, authenticated
  using (is_published = true and verification_status = 'verified');
create policy "trusted staff can manage partner categories"
  on public.partner_categories for all to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') in ('admin','moderator'))
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') in ('admin','moderator'));
create policy "trusted staff can manage partner directory"
  on public.partner_directory for all to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') in ('admin','moderator'))
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') in ('admin','moderator'));

grant select on public.partner_categories to anon, authenticated;
grant select on public.partner_directory to anon, authenticated;
grant insert, update, delete on public.partner_categories to authenticated;
grant insert, update, delete on public.partner_directory to authenticated;

insert into public.partner_categories (slug,name,description,sort_order) values
 ('hospedagem','Hotéis, pousadas e motéis','Estabelecimentos de hospedagem; publicação somente após validação individual.',10),
 ('moteis','Motéis','Estabelecimentos identificados por atividade de motel; validar operação e nome antes de publicar.',15),
 ('floriculturas','Floriculturas e flores','Flores, buquês, arranjos e plantas.',20),
 ('presentes','Presentes e experiências','Presentes, cestas, caixas e lembranças.',30),
 ('gastronomia','Restaurantes e gastronomia','Restaurantes e locais para encontros.',40),
 ('bares','Bares e botecos','Bares, botecos e espaços de convivência.',50),
 ('eventos','Eventos e entretenimento','Espaços culturais, eventos e experiências.',60),
 ('lazer','Lazer e atividades','Atividades recreativas e experiências locais.',70),
 ('tecnologia','Tecnologia e serviços digitais','Possíveis fornecedores técnicos do ecossistema MY5.',80)
on conflict (slug) do nothing;

-- Candidate seed records are loaded separately from the Afro Local source snapshot.
-- Keep every imported record pending_review and unpublished until independently checked.
