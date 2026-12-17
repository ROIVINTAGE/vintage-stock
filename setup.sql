create table public.garments(
 id uuid primary key default gen_random_uuid(),
 owner uuid not null default auth.uid() references auth.users,
 created timestamptz not null default now(),
 sku text not null, title text not null, category text not null,
 size text, location text, price bigint not null check(price>=0),
 sold timestamptz, amount bigint check(amount>=0),
 version integer not null default 1,
 unique(owner,sku), check((sold is null)=(amount is null))
);
alter table public.garments enable row level security;
revoke all on public.garments from anon,authenticated;
grant select,insert,update on public.garments to authenticated;
create policy own_items on public.garments for all to authenticated
using (owner=auth.uid()) with check(owner=auth.uid());
