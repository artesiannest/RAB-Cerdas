# Pemeriksaan versi Supabase

Sintaks app.js lulus pemeriksaan Node.js.
Skema dan fungsi diuji pada PostgreSQL PGlite dengan adapter auth.uid untuk mensimulasikan identitas Supabase: penolakan akses anonim, akun nonaktif, isolasi profil, viewer hanya baca, larangan update tabel langsung, kepemilikan proyek PM, konflik versi, persetujuan hanya admin, penguncian RAB, serta realisasi finance dan transaksi yang tidak dapat dihapus.

Konfigurasi default memakai Supabase. Paket tidak memuat backend Neon, connection string, atau password database.
Koneksi ke proyek Supabase nyata, login melalui layanan Supabase Auth, dan pemeriksaan visual browser belum dilakukan pada putaran ini. Database cloud pengguna belum diubah. Data Neon tidak disalin otomatis.

Pembaruan dashboard: pemeriksaan sintaks JS serta tes grafik 6/12 bulan, saldo awal kumulatif, pengecualian transaksi batal/tanggal mendatang, baseline, data kosong dan render SVG/tabel lulus. Tampilan browser belum diperiksa pada putaran ini.
