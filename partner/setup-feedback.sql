-- =====================================================================
-- Feedback-Links pro Berater (Partner-Portal)
-- Jeder Partner legt eigene Vereine/Links an und sieht nur deren Antworten.
-- Admins sehen alles. Einmalig im Supabase SQL-Editor ausführen (idempotent).
-- =====================================================================

-- ---------- Besitzer-Spalten ----------
alter table public.feedback_vereine   add column if not exists owner_email text;
alter table public.feedback_vereine   alter column owner_email set default public.my_email();
alter table public.feedback_antworten add column if not exists owner_email text;

-- Bestehende Vereine gehören dem ersten Admin
update public.feedback_vereine set owner_email = 'info@fidrumfinance.com' where owner_email is null;
update public.feedback_antworten a set owner_email = v.owner_email
  from public.feedback_vereine v where v.slug = a.veranstaltung and a.owner_email is null;

create index if not exists feedback_vereine_owner_idx   on public.feedback_vereine (owner_email);
create index if not exists feedback_antworten_owner_idx on public.feedback_antworten (owner_email);

-- ---------- Jede neue Antwort bekommt den Besitzer ihres Links ----------
create or replace function public.feedback_set_owner() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  new.owner_email := (select owner_email from feedback_vereine where slug = new.veranstaltung);
  return new;
end $$;

drop trigger if exists feedback_set_owner on public.feedback_antworten;
create trigger feedback_set_owner before insert on public.feedback_antworten
  for each row execute function public.feedback_set_owner();

-- ---------- Öffentlich: Vereinsname + Branding des Beraters fürs Formular ----------
create or replace function public.feedback_info(p_slug text) returns json
language sql stable security definer set search_path = public as $$
  select json_build_object(
    'name', v.name,
    'email', v.owner_email,
    'brand', case when b.email is null then null else json_build_object(
      'name', b.name, 'claim', b.claim, 'logo', b.logo,
      'contact', b.contact) end)
  from feedback_vereine v
  left join brandings b on b.email = v.owner_email
  where v.slug = lower(p_slug);
$$;
revoke all on function public.feedback_info(text) from public;
grant execute on function public.feedback_info(text) to anon, authenticated;

-- ---------- Partner legt einen Verein an (eindeutiger Link wird erzeugt) ----------
create or replace function public.feedback_verein_anlegen(p_name text) returns text
language plpgsql security definer set search_path = public as $$
declare base text; s text; i int := 2; n text := btrim(coalesce(p_name, ''));
begin
  if not public.is_member() then raise exception 'Kein Zugriff.'; end if;
  if char_length(n) < 1 or char_length(n) > 120 then raise exception 'Bitte einen Namen (max. 120 Zeichen) angeben.'; end if;
  base := lower(n);
  base := replace(replace(replace(replace(base, 'ä', 'ae'), 'ö', 'oe'), 'ü', 'ue'), 'ß', 'ss');
  base := regexp_replace(base, '[^a-z0-9]+', '-', 'g');
  base := left(regexp_replace(base, '^-+|-+$', '', 'g'), 55);
  base := regexp_replace(base, '-+$', '');
  if base = '' then base := 'verein'; end if;
  s := base;
  while exists (select 1 from feedback_vereine where slug = s) loop
    s := base || '-' || i; i := i + 1;
  end loop;
  insert into feedback_vereine (slug, name, owner_email) values (s, n, public.my_email());
  return s;
end $$;
revoke all on function public.feedback_verein_anlegen(text) from public;
grant execute on function public.feedback_verein_anlegen(text) to authenticated;

-- ---------- Zugriffsregeln ----------
drop policy if exists vereine_public_select on public.feedback_vereine;
drop policy if exists vereine_select        on public.feedback_vereine;
create policy vereine_select on public.feedback_vereine for select to authenticated
  using (public.is_admin() or (owner_email = public.my_email() and public.is_member()));

drop policy if exists vereine_admin_update on public.feedback_vereine;
drop policy if exists vereine_update       on public.feedback_vereine;
create policy vereine_update on public.feedback_vereine for update to authenticated
  using (public.is_admin() or (owner_email = public.my_email() and public.is_member()))
  with check (public.is_admin() or (owner_email = public.my_email() and public.is_member()));

drop policy if exists vereine_admin_delete on public.feedback_vereine;
drop policy if exists vereine_delete       on public.feedback_vereine;
create policy vereine_delete on public.feedback_vereine for delete to authenticated
  using (public.is_admin() or (owner_email = public.my_email() and public.is_member()));

drop policy if exists feedback_admin_select on public.feedback_antworten;
drop policy if exists feedback_select       on public.feedback_antworten;
create policy feedback_select on public.feedback_antworten for select to authenticated
  using (public.is_admin() or (owner_email = public.my_email() and public.is_member()));
