create table if not exists public.orders (
 id uuid primary key default gen_random_uuid(),
 name text not null check (char_length(trim(name)) between 1 and 70),
 coffee text not null check (coffee in ('Espresso','Double espresso','Café long','Doppio','Tisane')),
 milk boolean not null default true,
 comment text check (comment is null or char_length(comment)<=240),
 status text not null default 'pending' check (status in ('pending','completed')),
 created_at timestamptz not null default now()
);
alter table public.orders enable row level security;
revoke all on public.orders from anon, authenticated;
grant insert (name,coffee,milk,comment) on public.orders to anon;
grant select,update,delete on public.orders to authenticated;
drop policy if exists "Public can place orders" on public.orders;
create policy "Public can place orders" on public.orders for insert to anon with check (status='pending');
drop policy if exists "Admins can read orders" on public.orders;
create policy "Admins can read orders" on public.orders for select to authenticated using ((auth.jwt()->'app_metadata'->>'role')='admin');
drop policy if exists "Admins can update orders" on public.orders;
create policy "Admins can update orders" on public.orders for update to authenticated using ((auth.jwt()->'app_metadata'->>'role')='admin') with check ((auth.jwt()->'app_metadata'->>'role')='admin');
drop policy if exists "Admins can delete orders" on public.orders;
create policy "Admins can delete orders" on public.orders for delete to authenticated using ((auth.jwt()->'app_metadata'->>'role')='admin');
do $$ begin alter publication supabase_realtime add table public.orders; exception when duplicate_object then null; end $$;