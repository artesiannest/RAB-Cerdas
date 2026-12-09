-- Upgrade tanpa menghapus data atau mengubah hak akses. Jalankan sesudah schema.sql/v2.
begin;
create or replace function public.rabin_budget_total(p jsonb) returns numeric language sql immutable set search_path=pg_catalog,public as $$
 with subtotal as (select coalesce(sum(round((value->>'qty')::numeric*(value->>'price')::numeric)),0) n from jsonb_array_elements(p->'lines')),
 net as (select n-round(n*(p->>'discount')::numeric/100) n from subtotal)
 select n+round(n*(p->>'tax')::numeric/100)+round(n*(p->>'contingency')::numeric/100) from net
$$;
revoke all on function public.rabin_budget_total(jsonb) from public;

create or replace function public.rabin_validate_estimate(p jsonb,strict_check boolean)
returns void language plpgsql set search_path=pg_catalog,public as $$
declare l jsonb; resource jsonb; k text; calc numeric; qty_calc numeric;
begin
 if strict_check and coalesce(p->>'planningVersion','')<>'2' then
  raise exception 'Lengkapi dasar estimasi melalui Edit proyek sebelum pengajuan/persetujuan.';
 end if;
 if coalesce(p->>'planningVersion','')<>'2' then return; end if;
 if coalesce(p->>'projectType','') not in ('it','service','construction','procurement','event','operations') then raise exception 'Jenis proyek tidak valid.'; end if;
 if coalesce(p->>'estimateDate','')='' then raise exception 'Tanggal estimasi wajib diisi.'; end if;
 if (p->>'estimateDate')::date>current_date then raise exception 'Tanggal estimasi tidak boleh di masa depan.'; end if;
 if strict_check then
  foreach k in array array['location','scope','deliverables','assumptions','riskBasis','taxBasis'] loop
   if length(trim(coalesce(p->>k,'')))=0 then raise exception 'Dasar estimasi belum lengkap: %',k; end if;
  end loop;
  if exists(select 1 from jsonb_array_elements(p->'lines') a cross join jsonb_array_elements(p->'lines') b where a->>'id'<>b->>'id' and starts_with(lower(trim(b->>'itemCode')),lower(trim(a->>'itemCode'))||'.')) then raise exception 'Kode induk WBS tidak boleh sekaligus menjadi item berbiaya; gunakan kelompok pekerjaan.'; end if;
  if (select count(*) from jsonb_array_elements(p->'lines'))<>(select count(distinct lower(trim(value->>'itemCode'))) from jsonb_array_elements(p->'lines')) then raise exception 'Kode item/WBS harus unik.'; end if;
 end if;
 for l in select value from jsonb_array_elements(p->'lines') loop
  if (l->>'qty')::numeric<>round((l->>'qty')::numeric,3) or (l->>'price')::numeric<>round((l->>'price')::numeric,2) then raise exception 'Volume maksimal 3 desimal dan harga satuan maksimal 2 desimal.'; end if;
  if round((l->>'qty')::numeric*(l->>'price')::numeric)>100000000000000 then raise exception 'Jumlah satu item melewati batas Rp100 triliun.'; end if;
  if coalesce(l->>'quantityMode','manual') not in ('manual','factors') or coalesce(l->>'pricingMode','manual') not in ('manual','analysis') then raise exception 'Metode volume/harga tidak valid.'; end if;
  if l->>'quantityMode'='factors' then
   foreach k in array array['factorA','factorB','factorC'] loop
    if coalesce((l->>k)::numeric,0) not between 0.001 and 1000000000 or (l->>k)::numeric<>round((l->>k)::numeric,3) then raise exception 'Faktor volume tidak valid.'; end if;
   end loop;
   qty_calc:=round((l->>'factorA')::numeric*(l->>'factorB')::numeric*(l->>'factorC')::numeric,3);
   if qty_calc<>(l->>'qty')::numeric then raise exception 'Volume tidak sesuai A x B x C.'; end if;
  end if;
  if l->>'pricingMode'='analysis' then
   if jsonb_typeof(l->'resources') is distinct from 'array' then raise exception 'Sumber daya analisis harus berupa array.'; end if;
   if jsonb_array_length(l->'resources') not between 1 and 100 then raise exception 'Analisis memerlukan 1 sampai 100 sumber daya.'; end if;
   if coalesce((l->>'overheadRate')::numeric,-1) not between 0 and 100 then raise exception 'Markup analisis tidak valid.'; end if;
   calc:=0;
   for resource in select value from jsonb_array_elements(l->'resources') loop
    if coalesce(resource->>'type','') not in ('material','labor','equipment','service') or length(trim(coalesce(resource->>'name','')))=0 or length(trim(coalesce(resource->>'unit','')))=0 or length(trim(coalesce(resource->>'source','')))=0 then raise exception 'Lengkapi identitas dan sumber harga sumber daya.'; end if;
    if coalesce((resource->>'coefficient')::numeric,0) not between 0.000001 and 1000000000 or (resource->>'coefficient')::numeric<>round((resource->>'coefficient')::numeric,6) then raise exception 'Koefisien sumber daya tidak valid (maksimal 6 desimal).'; end if;
    if coalesce((resource->>'price')::numeric,-1) not between 0 and 1000000000000 or (resource->>'price')::numeric<>round((resource->>'price')::numeric,2) then raise exception 'HSD sumber daya tidak valid (maksimal 2 desimal).'; end if;
    calc:=calc+(resource->>'coefficient')::numeric*(resource->>'price')::numeric;
   end loop;
   calc:=round(calc*(1+(l->>'overheadRate')::numeric/100),2);
   if calc<>(l->>'price')::numeric then raise exception 'Harga satuan tidak sesuai analisis sumber daya dan markup.'; end if;
  end if;
  if strict_check then
   foreach k in array array['itemCode','workGroup','specification','qtyBasis','priceSource','priceDate'] loop
    if length(trim(coalesce(l->>k,'')))=0 then raise exception 'Item % belum lengkap: %',l->>'name',k; end if;
   end loop;
   if (l->>'priceDate')::date>(p->>'estimateDate')::date then raise exception 'Tanggal sumber harga melebihi tanggal estimasi.'; end if;
   if (l->>'price')::numeric=0 and length(trim(coalesce(l->>'zeroReason','')))=0 then raise exception 'Harga nol harus memiliki alasan.'; end if;
  end if;
 end loop;
 if public.rabin_budget_total(p)>100000000000000 then raise exception 'Total RAB melewati batas Rp100 triliun.'; end if;
end $$;
revoke all on function public.rabin_validate_estimate(jsonb,boolean) from public;


commit;
