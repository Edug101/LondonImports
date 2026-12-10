-- London Imports | Tamanho do frasco (ml) dos perfumes. Pode rodar mais de uma vez sem erro.
-- Não mexe nos produtos que já existem: a coluna nova começa vazia.

alter table public.products add column if not exists volume_ml integer;
alter table public.products drop constraint if exists products_volume_ml_ck;
alter table public.products add constraint products_volume_ml_ck check (volume_ml is null or volume_ml between 1 and 5000);
