-- ---------- Vorstellungsfolie pro Partner ----------
-- Erweitert public.brandings um die Felder der persoenlichen Startfolie.
-- Einmal im Supabase SQL-Editor ausfuehren. Mehrfaches Ausfuehren ist unschaedlich.

alter table public.brandings
  add column if not exists photo          text,
  add column if not exists intro_on       boolean not null default true,
  add column if not exists intro_eyebrow  text,
  add column if not exists intro_title    text,
  add column if not exists intro_accent   text,
  add column if not exists intro_text     text,
  add column if not exists intro_points   jsonb not null default '[]'::jsonb,
  add column if not exists intro_stats    jsonb not null default '[]'::jsonb;

do $$ begin
  alter table public.brandings add constraint brandings_photo_len
    check (photo is null or char_length(photo) <= 600000);
exception when duplicate_object then null; end $$;

-- Die bestehenden RLS-Policies von brandings gelten unveraendert weiter:
-- jeder Partner sieht und pflegt nur die eigene Zeile, der Admin alle.
