# Update format perancangan RAB v2

1. Export JSON dari Pengaturan sebagai cadangan.
2. Pada proyek Supabase yang sudah memiliki tabel RAB, buka supabase/update_perancangan_v2.sql melalui Notepad, salin seluruh isi, lalu jalankan di SQL Editor. Skrip memperbarui fungsi; tidak menghapus tabel atau proyek.
3. Untuk proyek Supabase baru, jalankan supabase/schema.sql saja; sudah mencakup validasi v2. Buat akun melalui Authentication dan beri profil seperti panduan sebelumnya.
4. Upload ulang index.html, app.js, style.css ke root repository. Pertahankan config.js Anda.
5. Tunggu GitHub Pages selesai deploy, lalu Ctrl+Shift+R.
6. Proyek lama tetap tampil. Untuk pengajuan baru, kembalikan ke draf melalui admin jika masih review; Edit proyek untuk mengisi format terstruktur, lalu lengkapi masing-masing item. Proyek disetujui perlu Buat revisi sebelum dasar estimasi/anggaran diubah. Tidak ada konversi harga atau pengisian sumber harga otomatis.
7. Uji satu proyek draf: faktor 2 x 10 x 1 = 20; analisis 8 jam x Rp50.000 ditambah markup 10% = Rp440.000 per satuan; total 20 x Rp440.000 = Rp8.800.000 sebelum penyesuaian. Ini contoh aritmetika, bukan tarif resmi.
8. Buka Dasar Estimasi; lengkapi temuan. Ajukan, setujui sebagai admin, catat realisasi sebagai finance dan periksa cetak lengkap.

Jika SQL belum diperbarui, aplikasi dapat menampilkan kolom baru tetapi pemeriksaan server/snapshot baru belum aktif. Jangan menganggap update selesai sebelum langkah 2 berhasil.
