-- =====================================================================
-- SK Bite Advisor: shared catch log, podiums and contests (Supabase)
-- =====================================================================
-- Run this whole file once in the Supabase dashboard: SQL Editor → New
-- query → paste → Run. It is safe to run again; it won't duplicate data.
--
-- No secrets in this file. It is committed to the public repo on purpose.
--
-- How sign-in works:
--   * The app signs each phone in with Supabase "anonymous sign-in" (no
--     email, no phone number, nothing sent).
--   * The person taps their name and types a 4-digit PIN. The database
--     checks the PIN (stored only as a bcrypt hash) and links that phone's
--     session to the angler.
--   * 5 wrong PINs lock that name for 15 minutes.
--   * Only names the organizer added can be used.
--
-- Security rules (row-level security):
--   * Only signed-in anglers in the group can see its catches, photos,
--     contests and the angler list with details.
--   * Anglers can add, edit and delete only their own catches, photos and
--     tallies (Log a Tally day counts).
--   * Only the organizer can add/remove anglers, reset PINs, manage
--     contests, and hide/un-hide catches.
-- =====================================================================

create extension if not exists pgcrypto with schema extensions;

-- ---------------------------------------------------------------------
-- Tables
-- ---------------------------------------------------------------------

create table if not exists public.groups (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  created_at  timestamptz not null default now()
);

create table if not exists public.members (
  id               uuid primary key default gen_random_uuid(),
  group_id         uuid not null references public.groups(id) on delete cascade,
  display_name     text not null check (char_length(btrim(display_name)) between 1 and 30),
  pin_hash         text,                      -- null until the angler picks a PIN
  is_organizer     boolean not null default false,
  active           boolean not null default true,  -- "removed" anglers are set inactive
  failed_attempts  integer not null default 0,
  locked_until     timestamptz,
  created_at       timestamptz not null default now()
);
create unique index if not exists members_group_name_uq
  on public.members (group_id, lower(btrim(display_name)));

-- Which signed-in phone session belongs to which angler.
create table if not exists public.member_devices (
  user_id     uuid primary key references auth.users(id) on delete cascade,
  member_id   uuid not null references public.members(id) on delete cascade,
  created_at  timestamptz not null default now()
);

create table if not exists public.catches (
  id          uuid primary key default gen_random_uuid(),
  member_id   uuid not null references public.members(id) on delete cascade,
  group_id    uuid not null references public.groups(id) on delete cascade,
  client_id   text not null,                 -- set by the app; stops double uploads
  species     text not null check (species in (
                'Walleye','Northern Pike','Yellow Perch','Lake Trout','Lake Whitefish',
                'Burbot','Arctic Grayling','Brook Trout','Brown Trout','Rainbow Trout',
                'Sauger','Splake','Lake Sturgeon','Channel Catfish','Cutthroat Trout',
                'Tiger Trout','Largemouth Bass','Common Carp')),
  length_in   numeric(5,2) check (length_in is null or (length_in > 0 and length_in < 200)),
                                             -- the app requires length for new catches;
                                             -- old weight-only catches may be null
  weight_lb   numeric(6,2) check (weight_lb is null or (weight_lb > 0 and weight_lb < 500)),
  lure        text check (lure is null or char_length(lure) <= 200),
  depth       text check (depth is null or char_length(depth) <= 50),
  water_type  text check (water_type is null or char_length(water_type) <= 50),
  notes       text check (notes is null or char_length(notes) <= 2000),
  conditions  text check (conditions is null or char_length(conditions) <= 2000),
  lat         double precision check (lat is null or lat between -90 and 90),
  lon         double precision check (lon is null or lon between -180 and 180),
  caught_at   timestamptz not null,
  photo_path  text,
  hidden      boolean not null default false,  -- set only by the organizer
  created_at  timestamptz not null default now(),
  unique (member_id, client_id)
);
create index if not exists catches_group_species_idx on public.catches (group_id, species, caught_at);
create index if not exists catches_member_idx on public.catches (member_id);

create table if not exists public.contests (
  id          uuid primary key default gen_random_uuid(),
  group_id    uuid not null references public.groups(id) on delete cascade,
  name        text not null check (char_length(btrim(name)) between 1 and 60),
  starts_on   date not null,
  ends_on     date not null,
  species     text[] not null check (cardinality(species) > 0),
  created_at  timestamptz not null default now(),
  check (ends_on >= starts_on)
);

-- Tallies ("Log a Tally"): a quick day count, e.g. Blackstrap, 1 pike, 8 perch.
-- No photo or length; never counts in contests. counts = {"Yellow Perch": 8, ...},
-- or {} for a skunked day (fished, no fish; Dec 2026).
create or replace function public.valid_tally_counts(c jsonb) returns boolean
language plpgsql immutable set search_path = public as $$
declare e record; n int := 0;
begin
  if c is null or jsonb_typeof(c) <> 'object' then return false; end if;
  for e in select * from jsonb_each(c) loop
    n := n + 1;
    if e.key not in ('Walleye','Northern Pike','Yellow Perch','Lake Trout','Lake Whitefish',
                     'Burbot','Arctic Grayling','Brook Trout','Brown Trout','Rainbow Trout',
                     'Sauger','Splake','Lake Sturgeon','Channel Catfish','Cutthroat Trout',
                     'Tiger Trout','Largemouth Bass','Common Carp')
       or jsonb_typeof(e.value) <> 'number'
       or (e.value)::numeric <> trunc((e.value)::numeric)
       or (e.value)::numeric < 1 or (e.value)::numeric > 999 then
      return false;
    end if;
  end loop;
  return n between 0 and 18;   -- {} = a skunked day (fished, no fish)
end $$;

create table if not exists public.tallies (
  id          uuid primary key default gen_random_uuid(),
  member_id   uuid not null references public.members(id) on delete cascade,
  group_id    uuid not null references public.groups(id) on delete cascade,
  client_id   text not null,                 -- set by the app; stops double uploads
  fished_on   date not null,
  lake        text check (lake is null or char_length(lake) <= 100),
  water_type  text check (water_type is null or char_length(water_type) <= 50),
  depth       text check (depth is null or char_length(depth) <= 50),
  notes       text check (notes is null or char_length(notes) <= 2000),
  conditions  text check (conditions is null or char_length(conditions) <= 2000),
  lat         double precision check (lat is null or lat between -90 and 90),
  lon         double precision check (lon is null or lon between -180 and 180),
  counts      jsonb not null check (public.valid_tally_counts(counts)),
  created_at  timestamptz not null default now(),
  unique (member_id, client_id)
);
create index if not exists tallies_group_day_idx on public.tallies (group_id, fished_on);
create index if not exists tallies_member_idx on public.tallies (member_id);

-- ---------------------------------------------------------------------
-- Helper functions used by the security rules
-- ---------------------------------------------------------------------

create or replace function public.my_member_id() returns uuid
language sql stable security definer set search_path = public as $$
  select m.id from public.member_devices d
  join public.members m on m.id = d.member_id
  where d.user_id = auth.uid() and m.active
$$;

create or replace function public.my_group_id() returns uuid
language sql stable security definer set search_path = public as $$
  select m.group_id from public.member_devices d
  join public.members m on m.id = d.member_id
  where d.user_id = auth.uid() and m.active
$$;

create or replace function public.i_am_organizer() returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce((
    select m.is_organizer from public.member_devices d
    join public.members m on m.id = d.member_id
    where d.user_id = auth.uid() and m.active), false)
$$;

-- ---------------------------------------------------------------------
-- Row-level security
-- ---------------------------------------------------------------------

alter table public.groups         enable row level security;
alter table public.members        enable row level security;
alter table public.member_devices enable row level security;
alter table public.catches        enable row level security;
alter table public.contests       enable row level security;
alter table public.tallies        enable row level security;

-- Table privileges: nothing for signed-out visitors; signed-in sessions get
-- only what the policies below allow. Members and devices change only
-- through the functions further down.
revoke all on public.groups, public.members, public.member_devices,
              public.catches, public.contests, public.tallies from anon, authenticated;
grant select on public.groups, public.contests to authenticated;
-- PIN hashes and lockout counters are never readable from the app.
grant select (id, group_id, display_name, is_organizer, active, created_at)
  on public.members to authenticated;
grant select, delete on public.catches to authenticated;
grant insert (member_id, group_id, client_id, species, length_in, weight_lb, lure, depth,
              water_type, notes, conditions, lat, lon, caught_at, photo_path)
  on public.catches to authenticated;
grant update (species, length_in, weight_lb, lure, depth, water_type, notes,
              conditions, lat, lon, caught_at, photo_path)
  on public.catches to authenticated;
grant insert, update, delete on public.contests to authenticated;
grant select, delete on public.tallies to authenticated;
grant insert (member_id, group_id, client_id, fished_on, lake, water_type, depth, notes,
              conditions, lat, lon, counts)
  on public.tallies to authenticated;
grant update (fished_on, lake, water_type, depth, notes, conditions, lat, lon, counts)
  on public.tallies to authenticated;

drop policy if exists groups_select on public.groups;
create policy groups_select on public.groups for select to authenticated
  using (id = public.my_group_id());

drop policy if exists members_select on public.members;
create policy members_select on public.members for select to authenticated
  using (group_id = public.my_group_id());

drop policy if exists catches_select on public.catches;
create policy catches_select on public.catches for select to authenticated
  using (group_id = public.my_group_id()
         and (not hidden or member_id = public.my_member_id() or public.i_am_organizer()));

drop policy if exists catches_insert on public.catches;
create policy catches_insert on public.catches for insert to authenticated
  with check (member_id = public.my_member_id() and group_id = public.my_group_id());

drop policy if exists catches_update on public.catches;
create policy catches_update on public.catches for update to authenticated
  using (member_id = public.my_member_id())
  with check (member_id = public.my_member_id() and group_id = public.my_group_id());

drop policy if exists catches_delete on public.catches;
create policy catches_delete on public.catches for delete to authenticated
  using (member_id = public.my_member_id());

drop policy if exists contests_select on public.contests;
create policy contests_select on public.contests for select to authenticated
  using (group_id = public.my_group_id());

drop policy if exists contests_write on public.contests;
create policy contests_write on public.contests for all to authenticated
  using (group_id = public.my_group_id() and public.i_am_organizer())
  with check (group_id = public.my_group_id() and public.i_am_organizer());

-- Tallies: the whole group can read them; each angler adds, edits and
-- deletes only their own.
drop policy if exists tallies_select on public.tallies;
create policy tallies_select on public.tallies for select to authenticated
  using (group_id = public.my_group_id());

drop policy if exists tallies_insert on public.tallies;
create policy tallies_insert on public.tallies for insert to authenticated
  with check (member_id = public.my_member_id() and group_id = public.my_group_id());

drop policy if exists tallies_update on public.tallies;
create policy tallies_update on public.tallies for update to authenticated
  using (member_id = public.my_member_id())
  with check (member_id = public.my_member_id() and group_id = public.my_group_id());

drop policy if exists tallies_delete on public.tallies;
create policy tallies_delete on public.tallies for delete to authenticated
  using (member_id = public.my_member_id());

-- ---------------------------------------------------------------------
-- Sign-in functions (called by the app)
-- ---------------------------------------------------------------------

-- Names for the "tap your name" list. Names only, visible before sign-in.
create or replace function public.list_anglers()
returns table (id uuid, display_name text, has_pin boolean)
language sql stable security definer set search_path = public as $$
  select m.id, m.display_name, m.pin_hash is not null
  from public.members m
  where m.active
  order by lower(m.display_name)
$$;

-- Internal: link the caller's session to an angler.
create or replace function public._link_device(p_member uuid) returns void
language sql security definer set search_path = public as $$
  insert into public.member_devices (user_id, member_id) values (auth.uid(), p_member)
  on conflict (user_id) do update set member_id = excluded.member_id, created_at = now()
$$;

-- First time (or after a reset): choose a PIN. Fails if the name already has one.
create or replace function public.angler_set_pin(p_member uuid, p_pin text)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare m public.members;
begin
  if auth.uid() is null then return jsonb_build_object('ok', false, 'error', 'no_session'); end if;
  if p_pin is null or p_pin !~ '^[0-9]{4}$' then
    return jsonb_build_object('ok', false, 'error', 'pin_format');
  end if;
  select * into m from public.members where id = p_member and active for update;
  if not found then return jsonb_build_object('ok', false, 'error', 'unknown_angler'); end if;
  if m.pin_hash is not null then return jsonb_build_object('ok', false, 'error', 'already_has_pin'); end if;
  update public.members
     set pin_hash = extensions.crypt(p_pin, extensions.gen_salt('bf')),
         failed_attempts = 0, locked_until = null
   where id = p_member;
  perform public._link_device(p_member);
  return jsonb_build_object('ok', true, 'member_id', m.id, 'display_name', m.display_name,
                            'is_organizer', m.is_organizer);
end $$;

-- Sign in with name + PIN. 5 wrong tries lock the name for 15 minutes.
create or replace function public.angler_sign_in(p_member uuid, p_pin text)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare m public.members;
begin
  if auth.uid() is null then return jsonb_build_object('ok', false, 'error', 'no_session'); end if;
  select * into m from public.members where id = p_member and active for update;
  if not found then return jsonb_build_object('ok', false, 'error', 'unknown_angler'); end if;
  if m.pin_hash is null then return jsonb_build_object('ok', false, 'error', 'needs_pin'); end if;
  if m.locked_until is not null and m.locked_until > now() then
    return jsonb_build_object('ok', false, 'error', 'locked', 'locked_until', m.locked_until);
  end if;
  if p_pin is null or p_pin !~ '^[0-9]{4}$'
     or extensions.crypt(p_pin, m.pin_hash) <> m.pin_hash then
    if m.failed_attempts + 1 >= 5 then
      update public.members set failed_attempts = 0,
             locked_until = now() + interval '15 minutes' where id = p_member;
      return jsonb_build_object('ok', false, 'error', 'locked',
                                'locked_until', now() + interval '15 minutes');
    end if;
    update public.members set failed_attempts = m.failed_attempts + 1 where id = p_member;
    return jsonb_build_object('ok', false, 'error', 'wrong_pin',
                              'attempts_left', 5 - (m.failed_attempts + 1));
  end if;
  update public.members set failed_attempts = 0, locked_until = null where id = p_member;
  perform public._link_device(p_member);
  return jsonb_build_object('ok', true, 'member_id', m.id, 'display_name', m.display_name,
                            'is_organizer', m.is_organizer);
end $$;

-- Who am I on this phone? Returns null if not signed in as an angler.
create or replace function public.my_angler() returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object('member_id', m.id, 'display_name', m.display_name,
                            'is_organizer', m.is_organizer, 'group_id', m.group_id)
  from public.member_devices d join public.members m on m.id = d.member_id
  where d.user_id = auth.uid() and m.active
$$;

create or replace function public.angler_sign_out() returns void
language sql security definer set search_path = public as $$
  delete from public.member_devices where user_id = auth.uid()
$$;

-- ---------------------------------------------------------------------
-- Organizer functions
-- ---------------------------------------------------------------------

create or replace function public.admin_add_angler(p_name text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare new_id uuid;
begin
  if not public.i_am_organizer() then return jsonb_build_object('ok', false, 'error', 'not_organizer'); end if;
  if p_name is null or char_length(btrim(p_name)) not between 1 and 30 then
    return jsonb_build_object('ok', false, 'error', 'name_format');
  end if;
  -- A previously removed angler with the same name comes back (keeps their catches).
  update public.members set active = true, pin_hash = null, failed_attempts = 0, locked_until = null
   where group_id = public.my_group_id() and lower(btrim(display_name)) = lower(btrim(p_name))
     and not active
  returning id into new_id;
  if new_id is null then
    begin
      insert into public.members (group_id, display_name)
      values (public.my_group_id(), btrim(p_name)) returning id into new_id;
    exception when unique_violation then
      return jsonb_build_object('ok', false, 'error', 'name_taken');
    end;
  end if;
  return jsonb_build_object('ok', true, 'member_id', new_id);
end $$;

-- "Remove" keeps the angler's catches but stops them signing in or appearing.
create or replace function public.admin_remove_angler(p_member uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
begin
  if not public.i_am_organizer() then return jsonb_build_object('ok', false, 'error', 'not_organizer'); end if;
  if p_member = public.my_member_id() then return jsonb_build_object('ok', false, 'error', 'cannot_remove_self'); end if;
  update public.members set active = false where id = p_member and group_id = public.my_group_id();
  if not found then return jsonb_build_object('ok', false, 'error', 'unknown_angler'); end if;
  delete from public.member_devices where member_id = p_member;
  return jsonb_build_object('ok', true);
end $$;

-- Forgotten PIN: clear it (catches are kept) and sign that angler out everywhere.
create or replace function public.admin_reset_pin(p_member uuid)
returns jsonb language plpgsql security definer set search_path = public as $$
begin
  if not public.i_am_organizer() then return jsonb_build_object('ok', false, 'error', 'not_organizer'); end if;
  update public.members set pin_hash = null, failed_attempts = 0, locked_until = null
   where id = p_member and group_id = public.my_group_id();
  if not found then return jsonb_build_object('ok', false, 'error', 'unknown_angler'); end if;
  delete from public.member_devices where member_id = p_member;
  return jsonb_build_object('ok', true);
end $$;

-- Hide or un-hide a catch (never edits or deletes it).
create or replace function public.admin_set_catch_hidden(p_catch uuid, p_hidden boolean)
returns jsonb language plpgsql security definer set search_path = public as $$
begin
  if not public.i_am_organizer() then return jsonb_build_object('ok', false, 'error', 'not_organizer'); end if;
  update public.catches set hidden = coalesce(p_hidden, false)
   where id = p_catch and group_id = public.my_group_id();
  if not found then return jsonb_build_object('ok', false, 'error', 'unknown_catch'); end if;
  return jsonb_build_object('ok', true);
end $$;

-- ---------------------------------------------------------------------
-- Contest leaderboard: each angler's longest fish of one species within
-- the contest dates (Saskatchewan time). Ties go to the earlier catch.
-- Runs with the caller's own permissions, so the security rules apply.
-- ---------------------------------------------------------------------

create or replace function public.contest_leaderboard(p_contest uuid, p_species text)
returns table (rank bigint, catch_id uuid, member_id uuid, display_name text,
               length_in numeric, weight_lb numeric, caught_at timestamptz, photo_path text)
language sql stable security invoker set search_path = public as $$
  with best as (
    select distinct on (c.member_id)
           c.id, c.member_id, m.display_name, c.length_in, c.weight_lb, c.caught_at, c.photo_path
    from public.catches c
    join public.members  m on m.id = c.member_id and m.active
    join public.contests k on k.id = p_contest and k.group_id = c.group_id
    where c.species = p_species
      and p_species = any (k.species)
      and c.length_in is not null
      and not c.hidden
      and (c.caught_at at time zone 'America/Regina')::date between k.starts_on and k.ends_on
    order by c.member_id, c.length_in desc, c.caught_at asc
  )
  select row_number() over (order by length_in desc, caught_at asc),
         id, member_id, display_name, length_in, weight_lb, caught_at, photo_path
  from best
  order by length_in desc, caught_at asc
$$;

-- ---------------------------------------------------------------------
-- Who may call which function
-- ---------------------------------------------------------------------

revoke execute on all functions in schema public from public, anon, authenticated;
grant execute on function public.list_anglers() to anon, authenticated;
grant execute on function public.my_member_id(), public.my_group_id(), public.i_am_organizer(),
                          public.angler_set_pin(uuid, text), public.angler_sign_in(uuid, text),
                          public.my_angler(), public.angler_sign_out(),
                          public.admin_add_angler(text), public.admin_remove_angler(uuid),
                          public.admin_reset_pin(uuid), public.admin_set_catch_hidden(uuid, boolean),
                          public.contest_leaderboard(uuid, text),
                          public.valid_tally_counts(jsonb)
  to authenticated;

-- ---------------------------------------------------------------------
-- Photo storage: private bucket, paths are <group_id>/<member_id>/<file>.jpg
-- ---------------------------------------------------------------------

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('catch-photos', 'catch-photos', false, 2097152, array['image/jpeg'])
on conflict (id) do nothing;

drop policy if exists catch_photos_select on storage.objects;
create policy catch_photos_select on storage.objects for select to authenticated
  using (bucket_id = 'catch-photos'
         and (storage.foldername(name))[1] = public.my_group_id()::text);

drop policy if exists catch_photos_insert on storage.objects;
create policy catch_photos_insert on storage.objects for insert to authenticated
  with check (bucket_id = 'catch-photos'
              and (storage.foldername(name))[1] = public.my_group_id()::text
              and (storage.foldername(name))[2] = public.my_member_id()::text);

drop policy if exists catch_photos_update on storage.objects;
create policy catch_photos_update on storage.objects for update to authenticated
  using (bucket_id = 'catch-photos'
         and (storage.foldername(name))[1] = public.my_group_id()::text
         and (storage.foldername(name))[2] = public.my_member_id()::text)
  with check (bucket_id = 'catch-photos'
              and (storage.foldername(name))[1] = public.my_group_id()::text
              and (storage.foldername(name))[2] = public.my_member_id()::text);

drop policy if exists catch_photos_delete on storage.objects;
create policy catch_photos_delete on storage.objects for delete to authenticated
  using (bucket_id = 'catch-photos'
         and (storage.foldername(name))[1] = public.my_group_id()::text
         and (storage.foldername(name))[2] = public.my_member_id()::text);

-- ---------------------------------------------------------------------
-- Starting data: one group and the organizer. The organizer picks a PIN
-- in the app the first time (tap your name). Change 'Kirk' here first if
-- you want a different display name.
-- ---------------------------------------------------------------------

insert into public.groups (name)
select 'SK Bite Crew' where not exists (select 1 from public.groups);

insert into public.members (group_id, display_name, is_organizer)
select g.id, 'Kirk', true from public.groups g
where not exists (select 1 from public.members where is_organizer)
order by g.created_at limit 1;
