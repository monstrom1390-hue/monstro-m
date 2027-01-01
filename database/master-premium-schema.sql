alter table public.animals add column sale_status text not null default 'available' check(sale_status in ('available','reserved','sold','upcoming')),add column morph text,add column sex text not null default 'unknown' check(sex in ('unknown','male','female')),add column birth_date date,add column parent_info_ja text,add column parent_info_pt text,add column extra_images text[] not null default '{}' check(cardinality(extra_images)<=2);
create table public.master_records (
 id uuid primary key default gen_random_uuid(),
 kind text not null check(kind in ('finance','breeding','care','document')),
 title text not null check(char_length(title) between 1 and 200),
 record_date date not null,
 details jsonb not null default '{}' check(jsonb_typeof(details)='object' and octet_length(details::text)<=50000),
 created_at timestamptz not null default now()
);
create index master_records_kind_date_idx on public.master_records(kind,record_date desc);
alter table public.master_records enable row level security;
revoke all on public.master_records from public,anon,authenticated;
grant select,insert,update,delete on public.master_records to authenticated;
create policy "MONSTRO owner only records" on public.master_records for all to authenticated using ((select auth.uid())='350046be-6c24-4a2e-af7c-4d5291cf1281'::uuid) with check ((select auth.uid())='350046be-6c24-4a2e-af7c-4d5291cf1281'::uuid);
create table public.breeding_news (
 id uuid primary key default gen_random_uuid(),
 title_ja text not null check(char_length(title_ja) between 1 and 200),
 title_pt text,
 body_ja text,
 body_pt text,
 news_date date not null default current_date,
 published boolean not null default false,
 created_at timestamptz not null default now()
);
alter table public.breeding_news enable row level security;
revoke all on public.breeding_news from public,anon,authenticated;
grant select on public.breeding_news to anon;
grant select,insert,update,delete on public.breeding_news to authenticated;
create policy "MONSTRO owner news management" on public.breeding_news for all to authenticated using ((select auth.uid())='350046be-6c24-4a2e-af7c-4d5291cf1281'::uuid) with check ((select auth.uid())='350046be-6c24-4a2e-af7c-4d5291cf1281'::uuid);
create policy "Published breeding news only" on public.breeding_news for select to anon,authenticated using(published=true);
notify pgrst,'reload schema';