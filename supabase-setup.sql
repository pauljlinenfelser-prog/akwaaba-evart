-- AKWAABA FROM EVART - Supabase setup
-- Paste this whole file into Supabase: SQL Editor -> New query -> Run.
-- Safe to run more than once.
--
-- What it does:
--   * greetings table: every greeting (from Evart) and reply (from Ghana).
--     New ones arrive with approved = false and stay hidden until you approve them.
--   * admins table: the email address(es) allowed to approve. You add yours
--     with one extra line (see the bottom of this file).
--   * videos storage bucket: private. Anyone can upload; only videos of
--     approved greetings can be watched; only admins can delete.

-- ---------- Tables ----------
create table if not exists public.greetings (
  id          uuid primary key default gen_random_uuid(),
  created_at  timestamptz not null default now(),
  side        text not null check (side in ('evart', 'ghana')),
  name        text not null check (char_length(name) between 1 and 40),
  caption     text not null default '' check (char_length(caption) <= 80),
  video_path  text not null check (char_length(video_path) <= 200),
  approved    boolean not null default false
);

create table if not exists public.admins (
  email text primary key
);

alter table public.greetings enable row level security;
alter table public.admins    enable row level security;   -- no policies: nobody can read it through the website

-- ---------- Helper checks ----------
create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins
                 where lower(email) = lower(coalesce(auth.jwt() ->> 'email', '')));
$$;

create or replace function public.video_is_public(path text) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.greetings where video_path = path and approved);
$$;

revoke all on function public.is_admin() from public;
revoke all on function public.video_is_public(text) from public;
grant execute on function public.is_admin() to anon, authenticated;
grant execute on function public.video_is_public(text) to anon, authenticated;

-- ---------- Who can do what with greetings ----------
grant select, insert on public.greetings to anon, authenticated;
grant update, delete on public.greetings to authenticated;
revoke all on public.admins from anon, authenticated;

drop policy if exists "anyone can send a greeting (unapproved)" on public.greetings;
create policy "anyone can send a greeting (unapproved)" on public.greetings
  for insert to anon, authenticated
  with check (approved = false);

drop policy if exists "approved greetings are public, admins see all" on public.greetings;
create policy "approved greetings are public, admins see all" on public.greetings
  for select to anon, authenticated
  using (approved or public.is_admin());

drop policy if exists "admins approve" on public.greetings;
create policy "admins approve" on public.greetings
  for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

drop policy if exists "admins delete" on public.greetings;
create policy "admins delete" on public.greetings
  for delete to authenticated
  using (public.is_admin());

-- ---------- Video storage ----------
-- 50 MB per video (the free-plan maximum).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('videos', 'videos', false, 52428800, array['video/*'])
on conflict (id) do update
  set public = false, file_size_limit = 52428800, allowed_mime_types = array['video/*'];

drop policy if exists "akwaaba: anyone can upload a video" on storage.objects;
create policy "akwaaba: anyone can upload a video" on storage.objects
  for insert to anon, authenticated
  with check (bucket_id = 'videos');

drop policy if exists "akwaaba: approved videos can be watched" on storage.objects;
create policy "akwaaba: approved videos can be watched" on storage.objects
  for select to anon, authenticated
  using (bucket_id = 'videos' and (public.video_is_public(name) or public.is_admin()));

drop policy if exists "akwaaba: admins delete videos" on storage.objects;
create policy "akwaaba: admins delete videos" on storage.objects
  for delete to authenticated
  using (bucket_id = 'videos' and public.is_admin());

-- ---------- Space check (added v13) ----------
-- Returns only totals (number of videos, bytes used). Used by the Approve page and the
-- weekly GitHub check, which also keeps this free project from pausing.
create or replace function public.video_space_used() returns json
language sql stable security definer set search_path = public, storage as $$
  select json_build_object(
    'files', count(*),
    'bytes', coalesce(sum((metadata ->> 'size')::bigint), 0))
  from storage.objects where bucket_id = 'videos';
$$;
revoke all on function public.video_space_used() from public;
grant execute on function public.video_space_used() to anon, authenticated;

-- ---------- LAST STEP (run separately, with YOUR email) ----------
-- After you create your login under Authentication -> Users -> Add user,
-- run this one line in a new query, with the same email you used there:
--
--   insert into public.admins (email) values ('your-email@example.com');
