-- Link each QC batch to the production order automatically created for IPQC.
alter table public.qc_batches
  add column if not exists production_id uuid references public.production_orders(id) on delete set null;

create index if not exists qc_batches_production_id_idx
  on public.qc_batches (production_id);
