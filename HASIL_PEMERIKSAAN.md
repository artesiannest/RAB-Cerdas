# Pemeriksaan versi Supabase

Sintaks app.js lulus pemeriksaan Node.js.
Skema dan fungsi diuji pada PostgreSQL PGlite dengan adapter auth.uid untuk mensimulasikan identitas Supabase: penolakan akses anonim, akun nonaktif, isolasi profil, viewer hanya baca, larangan update tabel langsung, kepemilikan proyek PM, konflik versi, persetujuan hanya admin, penguncian RAB, serta realisasi finance dan transaksi yang tidak dapat dihapus.

Konfigurasi default memakai Supabase. Paket tidak memuat backend Neon, connection string, atau password database.
Koneksi ke proyek Supabase nyata, login melalui layanan Supabase Auth, dan pemeriksaan visual browser belum dilakukan pada putaran ini. Database cloud pengguna belum diubah. Data Neon tidak disalin otomatis.

Pembaruan dashboard: pemeriksaan sintaks JS serta tes grafik 6/12 bulan, saldo awal kumulatif, pengecualian transaksi batal/tanggal mendatang, baseline, data kosong dan render SVG/tabel lulus. Tampilan browser belum diperiksa pada putaran ini.

## Perancangan RAB v2
Lulus pengujian DOM: formulir proyek, faktor volume, toggle metode harga, input sumber daya, pratinjau hitungan, simpan rincian, tab dasar estimasi, laporan cetak lengkap dan cleanup setelah cetak.
Lulus PostgreSQL PGlite: kelengkapan pengajuan, penolakan volume/harga analisis tidak konsisten, pembatasan persetujuan, metadata anggaran terkunci, snapshot dasar estimasi, dan migrasi fungsi tanpa menghapus proyek.
Lulus perbandingan pembulatan JS/SQL pada batas pecahan volume, HSD/HSP, markup dan total RAB. Grafik 6/12 bulan diuji ulang dan lulus.
Belum dilakukan pemeriksaan visual browser atau deployment ke proyek Supabase pengguna pada putaran ini. Acuan metodologis dan keterbatasan dicantumkan dalam PANDUAN_PERANCANGAN_RAB.md.


## Pembaruan v3
Lihat `PANDUAN_UPDATE_RAB_V3.md` untuk WBS bertingkat, rekap yang rekonsiliasi, perbandingan revisi, batas model pajak, dan langkah upgrade Supabase/GitHub Pages.
