-- Larks Records — esquema del catálogo.
-- Correr una sola vez en el SQL Editor del proyecto de Supabase.

create table if not exists records (
  id bigint generated always as identity primary key,
  artist text not null,
  album text not null,
  price numeric not null,
  condition text not null check (condition in ('Nuevo', 'Usado')),
  genre text not null,
  year integer not null,
  description text not null default '',
  images text[] not null default '{}',
  featured boolean not null default false,
  created_at date not null default current_date,
  stock integer not null default 1,
  pre_order boolean not null default false,
  edition_details jsonb
);

-- RLS: cualquiera puede LEER el catálogo (necesario para que la tienda pública funcione),
-- pero nadie puede insertar/editar/borrar con la clave pública (anon). Esas operaciones
-- las hacés vos desde el Table Editor de Supabase, con tu propio login.
alter table records enable row level security;

create policy "Public can read records"
  on records for select
  using (true);
