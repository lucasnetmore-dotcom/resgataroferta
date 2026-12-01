-- Execute este script no SQL Editor do seu projeto Supabase.
create extension if not exists pgcrypto;
create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  email text,
  postal_code text not null,
  energy text[] not null default '{}',
  provider text,
  contact_time text,
  consent boolean not null default false,
  source text default 'direto',
  campaign text,
  medium text,
  status text not null default 'Novo',
  created_at timestamptz not null default now()
);
alter table public.leads enable row level security;
-- O formulário público só pode inserir pedidos com consentimento.
create policy "Public can submit consented leads"
on public.leads for insert to anon
with check (consent = true);
-- Apenas utilizadores autenticados podem consultar e gerir leads.
create policy "Authenticated users can view leads"
on public.leads for select to authenticated using (true);
create policy "Authenticated users can update leads"
on public.leads for update to authenticated using (true) with check (true);
