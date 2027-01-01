-- Tighten and optimize RLS policies for the MY5 partner directory.
drop policy if exists "partner categories are publicly readable when active" on public.partner_categories;
drop policy if exists "trusted staff can manage partner categories" on public.partner_categories;
drop policy if exists "published partner directory is publicly readable" on public.partner_directory;
drop policy if exists "trusted staff can manage partner directory" on public.partner_directory;

create policy "read active categories or all for staff"
  on public.partner_categories for select to anon, authenticated
  using (is_active = true or ((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));
create policy "staff insert partner categories"
  on public.partner_categories for insert to authenticated
  with check (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));
create policy "staff update partner categories"
  on public.partner_categories for update to authenticated
  using (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'))
  with check (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));
create policy "staff delete partner categories"
  on public.partner_categories for delete to authenticated
  using (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));

create policy "read published partners or all for staff"
  on public.partner_directory for select to anon, authenticated
  using ((is_published = true and verification_status = 'verified')
    or ((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));
create policy "staff insert partner directory"
  on public.partner_directory for insert to authenticated
  with check (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));
create policy "staff update partner directory"
  on public.partner_directory for update to authenticated
  using (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'))
  with check (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));
create policy "staff delete partner directory"
  on public.partner_directory for delete to authenticated
  using (((select auth.jwt()) -> 'app_metadata' ->> 'role') in ('admin','moderator'));
