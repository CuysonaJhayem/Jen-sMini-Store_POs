-- ============================================================
--  Jen's Mini Mart — Supabase SQL Schema (Updated)
--  I-paste ni sa: Supabase Dashboard → SQL Editor → Run
-- ============================================================

-- 1. PRODUCTS (with category/department column)
create table if not exists products (
  id          bigint primary key generated always as identity,
  barcode     text unique not null,
  name        text not null,
  price       numeric not null,
  is_timbang  boolean default false,
  category    text default 'Others',
  created_at  timestamptz default now()
);

-- If products table already exists, add the category column:
-- ALTER TABLE products ADD COLUMN IF NOT EXISTS category text default 'Others';

-- 2. SALES
create table if not exists sales (
  id    bigint primary key generated always as identity,
  items jsonb not null,
  total numeric not null,
  type  text not null check (type in ('cash', 'utang')),
  date  timestamptz default now()
);

-- 3. DEBTS
create table if not exists debts (
  id         bigint primary key generated always as identity,
  name       text not null,
  balance    numeric not null default 0,
  created_at timestamptz default now()
);

-- 4. DEBT HISTORY
create table if not exists debt_history (
  id      bigint primary key generated always as identity,
  debt_id bigint references debts(id) on delete cascade,
  items   jsonb not null,
  total   numeric not null,
  date    timestamptz default now()
);

-- ============================================================
--  ROW LEVEL SECURITY
-- ============================================================
alter table products     enable row level security;
alter table sales        enable row level security;
alter table debts        enable row level security;
alter table debt_history enable row level security;

create policy "Allow all" on products     for all using (true) with check (true);
create policy "Allow all" on sales        for all using (true) with check (true);
create policy "Allow all" on debts        for all using (true) with check (true);
create policy "Allow all" on debt_history for all using (true) with check (true);

-- ============================================================
--  REALTIME (enable for Admin dashboard live monitoring)
--  Run these in Supabase SQL Editor:
-- ============================================================
-- alter publication supabase_realtime add table products;
-- alter publication supabase_realtime add table sales;
-- alter publication supabase_realtime add table debts;
