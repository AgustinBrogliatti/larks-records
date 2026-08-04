-- Larks Records — bucket público para fotos de discos que subas a futuro
-- desde el Table Editor / Storage de Supabase (no hace falta para migrar
-- los discos actuales, esos ya usan imágenes locales o de picsum).

insert into storage.buckets (id, name, public)
values ('record-images', 'record-images', true)
on conflict (id) do nothing;

create policy "Public can read record images"
  on storage.objects for select
  using (bucket_id = 'record-images');
