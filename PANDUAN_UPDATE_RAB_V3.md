# Pembaruan RAB perusahaan — v3

## Memasang pada aplikasi lama

1. Cadangkan data JSON dari menu Pengaturan dan simpan salinan berkas situs lama.
2. Jika belum memasang perancangan v2, jalankan SELURUH isi `supabase/update_perancangan_v2.sql` di Supabase SQL Editor. Jangan menjalankan potongan deklarasi atau loop saja.
3. Jalankan SELURUH isi `supabase/update_perancangan_v3.sql`. Script ini mengganti fungsi validasi/perhitungan tanpa menghapus proyek, akun, transaksi, atau mengubah hak akses. Untuk instalasi baru cukup jalankan `supabase/schema.sql`, yang sudah mencakup v3.
4. Perbarui `index.html`, `app.js`, dan `style.css` di repositori GitHub Pages. Pertahankan `config.js` milik Anda yang berisi URL dan publishable key Supabase. Jangan unggah service-role key.
5. Tunggu deployment Pages selesai, kemudian muat ulang dengan Ctrl+F5. Masuk, buka proyek draf, lalu periksa tab Dasar Estimasi, Rincian RAB, dan Riwayat.
6. Uji satu proyek contoh sebelum menggunakan data perusahaan. Data lama tetap terbaca; gunakan Edit proyek untuk mengisi dasar estimasi dan lengkapi bukti setiap item sebelum mengajukan kembali. Anggaran yang sudah disetujui tetap terkunci; buat revisi terlebih dahulu.

## WBS dan volume

- Kode item unik, misalnya `1.1.1`. Kode induk seperti `1.1` tidak boleh sekaligus dipakai sebagai item biaya jika `1.1.1` ada: hal itu berisiko menghitung biaya dua kali.
- Kelompok pekerjaan merupakan jalur hierarki, misalnya `01 Persiapan / 01.01 Survei`. Induk virtual dihitung dari anak, tanpa menyimpan baris biaya tambahan. Gunakan penamaan jalur konsisten.
- Satu item biaya merupakan paket pekerjaan terendah. Volume dapat dimasukkan langsung atau dihitung A × B × C. Volume maksimal 3 desimal; harga maksimal 2 desimal. Untuk pengukuran dengan banyak bagian/pengurangan, hitung volume neto dalam lembar ukur terpisah dan cantumkan referensinya pada dasar volume; aplikasi belum menyediakan lembar ukur multi-baris.

## Harga dan pajak

- Harga langsung harus memiliki sumber penawaran/dokumen dan tanggal. Analisis memakai Σ(koefisien × harga satuan dasar), kemudian markup biaya tidak langsung/keuntungan, dibulatkan 2 desimal. Koefisien adalah kebutuhan untuk SATU satuan pekerjaan.
- Setiap sumber daya harus memiliki nama, jenis, satuan, koefisien, HSD dan sumbernya. Tulis nomor/versi dokumen, tanggal, wilayah dan vendor pada sumber referensi. Sistem tidak memasok harga atau koefisien resmi.
- Jumlah item dibulatkan ke rupiah. Subtotal adalah jumlah seluruh item. Diskon dibulatkan dari subtotal. Neto = subtotal − diskon. Pajak tambahan dan cadangan masing-masing dibulatkan dari neto. Total = neto + pajak + cadangan.
- Kolom pajak adalah TARIF EFEKTIF PROYEK, bukan penetapan tarif hukum. Harga item harus belum mengandung pajak tambahan yang sama. Dokumentasikan dasar dan konversi penawaran pada Dasar pajak. Aplikasi belum menghitung DPP khusus, pemotongan PPh, pajak per item atau faktur perpajakan. Jika proyek memerlukan itu, estimator/keuangan harus menentukan perhitungan pendukung sebelum mengisi angka efektif.
- Cadangan tidak dikenakan pajak dalam rumus ini. Jangan menggunakan rumus ini tanpa penyesuaian perhitungan pendukung jika ketentuan kontrak berbeda.

## Rekap dan revisi

- Rekap WBS menampilkan biaya langsung, diskon, pajak, cadangan, total dan realisasi. Alokasi penyesuaian proporsional menggunakan sisa terbesar dalam rupiah, dengan urutan item sebagai pemutus seri. Diskon dialokasikan atas biaya langsung; pajak dan cadangan atas neto item setelah alokasi diskon.
- Total induk sudah mencakup anak. Jangan menjumlahkan semua baris semua tingkat. Baris Total proyek menghitung tiap item satu kali dan cocok dengan Ringkasan.
- Rekap tersedia di Dasar Estimasi, CSV dan cetakan lengkap.
- Riwayat membandingkan estimasi saat ini dengan snapshot yang dipilih: item ditambah/dihapus, volume/harga berubah, sumber harga, analisis dan dasar proyek. Selisih per item adalah biaya langsung; selisih total termasuk diskon/pajak/cadangan. Snapshot lama yang tidak memiliki semua metadata hanya dapat dibandingkan sejauh data tersedia.
- Persetujuan memerlukan kelengkapan dasar estimasi dan validasi server; konflik versi tetap ditolak agar perubahan pengguna lain tidak tertimpa.

## Hasil pemeriksaan

Lulus pemeriksaan sintaks, kesamaan hasil JavaScript/PostgreSQL, validasi volume faktor dan analisis sumber daya, pembatasan peran, pembekuan anggaran disetujui, snapshot revisi, migrasi tanpa kehilangan data, formulir DOM, cetak dan grafik. Tambahan 100 skenario menguji rekonsiliasi alokasi, pembulatan, WBS induk dan perubahan revisi. Pengujian memakai PostgreSQL lokal PGlite dan DOM simulasi; belum diuji terhadap proyek Supabase/deployment GitHub Pages Anda.
