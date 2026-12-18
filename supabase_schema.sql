-- RS FASHION POINT: run this whole script in Supabase SQL Editor.
create extension if not exists pgcrypto;
create table if not exists public.products (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 name text not null, category text not null check(category in ('Shirt','T-Shirt','Jeans','Lower','Trouser')),
 size text not null, color text, barcode text, qty integer not null default 0 check(qty>=0),
 buy_price numeric(12,2) not null default 0, sell_price numeric(12,2) not null default 0,
 created_at timestamptz not null default now()
);
create table if not exists public.customers (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 name text not null, phone text not null, address text, whatsapp_consent boolean not null default false,
 created_at timestamptz not null default now()
);
create table if not exists public.purchases (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 product_id uuid references public.products(id) on delete set null, product_name text not null,
 qty integer not null check(qty>0), buy_price numeric(12,2) not null, total numeric(12,2) not null,
 created_at timestamptz not null default now()
);
create table if not exists public.sales (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 product_id uuid references public.products(id) on delete set null, product_name text not null,
 qty integer not null check(qty>0), unit_price numeric(12,2) not null, total numeric(12,2) not null,
 profit numeric(12,2) not null default 0, customer_id uuid references public.customers(id) on delete set null,
 created_at timestamptz not null default now()
);
alter table public.products enable row level security;
alter table public.customers enable row level security;
alter table public.purchases enable row level security;
alter table public.sales enable row level security;
create policy "own products" on public.products for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
create policy "own customers" on public.customers for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
create policy "own purchases" on public.purchases for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
create policy "own sales" on public.sales for all using (auth.uid()=user_id) with check (auth.uid()=user_id);
