-- MONSTRO M Supabase setup
create table if not exists public.animals (
  id uuid primary key default gen_random_uuid(),
  name_ja text not null,
  name_pt text,
  price text,
  description_ja text,
  description_pt text,
  image_url text,
  is_available boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.animals enable row level security;
drop policy if exists "Public can read available animals" on public.animals;
create policy "Public can read available animals" on public.animals
for select to anon, authenticated using (is_available = true);
drop policy if exists "Owner can manage animals" on public.animals;
create policy "Owner can manage animals" on public.animals
for all to authenticated
using ((auth.jwt()->>'email') = 'monstro.m1390@gmail.com')
with check ((auth.jwt()->>'email') = 'monstro.m1390@gmail.com');

-- Storage bucket is created in Dashboard as animal-photos and set PUBLIC.
-- Public can retrieve images; only the owner account can upload/delete.
drop policy if exists "Owner upload animal photos" on storage.objects;
create policy "Owner upload animal photos" on storage.objects
for insert to authenticated
with check (bucket_id = 'animal-photos' and (auth.jwt()->>'email') = 'monstro.m1390@gmail.com');
drop policy if exists "Owner update animal photos" on storage.objects;
create policy "Owner update animal photos" on storage.objects
for update to authenticated
using (bucket_id = 'animal-photos' and (auth.jwt()->>'email') = 'monstro.m1390@gmail.com')
with check (bucket_id = 'animal-photos' and (auth.jwt()->>'email') = 'monstro.m1390@gmail.com');
drop policy if exists "Owner delete animal photos" on storage.objects;
create policy "Owner delete animal photos" on storage.objects
for delete to authenticated
using (bucket_id = 'animal-photos' and (auth.jwt()->>'email') = 'monstro.m1390@gmail.com');
