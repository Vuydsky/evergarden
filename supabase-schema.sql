-- Jalankan seluruh SQL ini di Supabase Dashboard > SQL Editor.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  updated_at timestamptz default now()
);
create table if not exists public.transactions (
  id text primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  amount numeric(18,2) not null check (amount > 0),
  type text not null check (type in ('income','expense')),
  category text not null,
  date date not null,
  note text default '',
  created_at timestamptz default now()
);
create table if not exists public.budgets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  category text not null,
  amount numeric(18,2) not null check (amount > 0),
  unique(user_id, category)
);
alter table public.profiles enable row level security;
alter table public.transactions enable row level security;
alter table public.budgets enable row level security;
drop policy if exists "profile own read" on public.profiles;
create policy "profile own read" on public.profiles for select using (auth.uid() = id);
drop policy if exists "profile own insert" on public.profiles;
create policy "profile own insert" on public.profiles for insert with check (auth.uid() = id);
drop policy if exists "profile own update" on public.profiles;
create policy "profile own update" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
drop policy if exists "transactions own all" on public.transactions;
create policy "transactions own all" on public.transactions for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "budgets own all" on public.budgets;
create policy "budgets own all" on public.budgets for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
-- Profil baru dibuat otomatis setelah signup.
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path = '' as $$
begin insert into public.profiles (id, display_name) values (new.id, coalesce(new.raw_user_meta_data ->> 'display_name', split_part(new.email,'@',1))); return new; end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();
