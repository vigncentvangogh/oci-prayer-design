-- ============================================================
-- OCI Prayer App — Supabase schema (portable)
-- Apply in the Supabase SQL editor.
-- Plain Postgres types + RLS. No Supabase-only constructs, so
-- the schema plants cleanly on a self-hosted Postgres later.
-- ============================================================

create extension if not exists pgcrypto;

-- ------------------------------------------------------------
-- USERS (profile shim over Supabase auth.users)
-- ------------------------------------------------------------
create table public.users (
  id         uuid primary key references auth.users(id) on delete cascade,
  name       text not null check (char_length(name) between 1 and 80),
  created_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- PRAYER WALL (named; direct-publish)
-- ------------------------------------------------------------
create table public.wall_posts (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null references public.users(id) on delete cascade,
  name       text not null,   -- display name captured at post time
  body       text not null check (char_length(body) between 1 and 2000),
  status     text not null default 'approved'
             check (status in ('approved','removed')),
  created_at timestamptz not null default now(),
  deleted_at timestamptz
);

-- ------------------------------------------------------------
-- COMMON PRAYER TIME (single authoritative row, set by Priest)
-- ------------------------------------------------------------
create table public.common_prayer (
  id         boolean primary key default true,  -- enforce single row
  time       time not null,
  updated_by uuid references public.users(id),
  updated_at timestamptz not null default now(),
  constraint common_prayer_single_row check (id)
);

-- ------------------------------------------------------------
-- CONTENT MANIFEST (versioning for hosted content)
-- ------------------------------------------------------------
create table public.content_ver (
  id           uuid primary key default gen_random_uuid(),
  slug         text not null unique,
  version      int  not null,
  hash         text not null,
  published_at timestamptz not null default now()
);

-- ------------------------------------------------------------
-- READINGS (hosted lectionary, day-basis)
-- ------------------------------------------------------------
create table public.readings (
  id          uuid primary key default gen_random_uuid(),
  day_slug    text not null unique,
  date        date not null unique,
  epistle_ref text not null,
  gospel_ref  text not null,
  body        text
);

-- ------------------------------------------------------------
-- FEAST / FASTING CALENDAR
--   fasting_level: 0 = no fast
--                  1 = fish, oil, wine allowed
--                  2 = dairy, eggs allowed
--                  3 = strict fast (vegan/xerophagy)
-- ------------------------------------------------------------
create table public.feast_cal (
  id            uuid primary key default gen_random_uuid(),
  date          date not null unique,
  name          text not null,
  fasting_level int  not null default 0 check (fasting_level between 0 and 3),
  synaxarion_id uuid references public.readings(id)
);

-- ------------------------------------------------------------
-- PSALTER (hosted Septuagint, LXX numbering, 20 kathismata)
-- ------------------------------------------------------------
create table public.psalter (
  id          uuid primary key default gen_random_uuid(),
  psalm_no    int  not null unique,   -- LXX numbering (1-151)
  kathisma    int  not null,          -- 1-20
  title       text,
  body        text not null,
  source      text not null,
  content_ver int
);

-- ------------------------------------------------------------
-- QUOTES (Church Fathers, season/feast-hooked)
-- ------------------------------------------------------------
create table public.quotes (
  id         uuid primary key default gen_random_uuid(),
  source     text not null,
  text       text not null,
  feast_hook text
);

-- ============================================================
-- Row-Level Security
-- ============================================================
alter table public.users        enable row level security;
alter table public.wall_posts   enable row level security;
alter table public.common_prayer enable row level security;
alter table public.content_ver  enable row level security;
alter table public.readings     enable row level security;
alter table public.feast_cal    enable row level security;
alter table public.psalter      enable row level security;
alter table public.quotes       enable row level security;

-- --- users ---------------------------------------------------
-- Anyone can read names; a user inserts only their own row.
create policy "users_select_all"     on public.users for select using (true);
create policy "users_insert_own"     on public.users for insert with check (auth.uid() = id);
create policy "users_update_own"     on public.users for update using (auth.uid() = id);

-- --- wall_posts ----------------------------------------------
-- Direct-publish: every post is visible immediately (default 'approved').
-- Read: any non-removed, non-deleted post (public).
-- Insert: any authenticated user; posts go live as 'approved'.
-- Update/Delete: author edits/deletes own post; admin removes violations
--   (via service_role / Edge Function, which bypasses RLS) by setting
--   status='removed' or deleted_at. Users cannot unremove others' posts.
create policy "wall_select_approved" on public.wall_posts
  for select using (status = 'approved' and deleted_at is null);
create policy "wall_insert_own"      on public.wall_posts
  for insert with check (auth.uid() = user_id and status = 'approved');
create policy "wall_update_own"      on public.wall_posts
  for update using (auth.uid() = user_id);
create policy "wall_delete_own"      on public.wall_posts
  for delete using (auth.uid() = user_id);

-- --- common_prayer --------------------------------------------
-- Everyone reads; only a moderator/priest (role check) writes.
-- NOTE: 'service_role' bypasses RLS. Use an Edge Function (which
-- runs as service_role) to write, rather than a broad update policy.
create policy "cp_select_all" on public.common_prayer for select using (true);

-- --- content (public read-only) --------------------------------
create policy "content_ver_select" on public.content_ver for select using (true);
create policy "readings_select"    on public.readings    for select using (true);
create policy "feast_select"       on public.feast_cal   for select using (true);
create policy "psalter_select"     on public.psalter     for select using (true);
create policy "quotes_select"      on public.quotes      for select using (true);

-- Writes to content tables, moderation of wall_posts, and the
-- common_prayer row are done via Supabase Edge Functions running
-- as service_role (bypasses RLS). No broad update/insert policies
-- for content tables keeps the surface minimal and privacy-clean.
