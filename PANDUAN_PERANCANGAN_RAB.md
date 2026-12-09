# Perancangan RAB berbagai proyek perusahaan

Versi ini menambahkan proses estimasi terstruktur pada RAB Cerdas. Ini adalah alat bantu perencanaan biaya dan kontrol, bukan sertifikasi kepatuhan pada seluruh standar sektor. Akurasi hasil bergantung pada lingkup, pengukuran, harga, koefisien dan verifikasi estimator.

## Jenis proyek
IT/perangkat lunak, jasa/konsultansi, konstruksi/renovasi, pengadaan barang, event/pemasaran, operasional/lainnya. Pilihan jenis tidak otomatis memasukkan harga, koefisien atau tarif pajak.

## Alur kerja
1. Buat proyek atau edit proyek lama saat status draf.
2. Isi jenis proyek, wilayah sumber harga, tanggal estimasi, rentang pelaksanaan, lingkup, hasil pekerjaan, asumsi/pengecualian, dasar pajak serta risiko/dasar cadangan. Bila pajak atau cadangan nol, tulis tidak dialokasikan/tidak berlaku beserta konteksnya.
3. Susun kelompok pekerjaan dan kode item/WBS unik (misalnya 1.1, 1.2). Kelompok adalah rekap satu tingkat, bukan pohon WBS bertingkat otomatis.
4. Untuk setiap item, isi spesifikasi, dasar volume, metode harga, sumber/nomor dokumen harga, dan tanggal referensi. Harga nol membutuhkan alasan saat pengajuan.
5. Buka Dasar Estimasi untuk melihat kekurangan wajib serta rekap per kelompok sebelum diskon/pajak/cadangan. Pengingat harga lebih dari 180 hari adalah kebijakan internal contoh, bukan batas umur harga wajib nasional.
6. Ajukan RAB setelah lengkap. PM pemilik dapat mengajukan; persetujuan hanya admin. Server memeriksa ulang angka dan kelengkapan, bukan hanya tampilan browser.
7. Setelah disetujui, anggaran dan dasar estimasi terkunci. Untuk mengubahnya, buat revisi. Snapshot menyimpan angka serta dasar estimasi versi sebelumnya. Progres dan kebutuhan tetap dikelola sesuai hak akses lama.
8. Finance mencatat pengeluaran per item yang sudah disetujui. Realisasi dicatat dari pengeluaran aktual termasuk pajak; ini bukan pengukuran nilai pekerjaan/Earned Value. Transaksi dibatalkan tidak dihitung.
9. Export CSV berisi dasar estimasi, rincian, sumber harga dan analisis sumber daya. Cetak RAB lengkap mencakup informasi yang sama secara terstruktur; pilih Simpan sebagai PDF pada dialog browser.

## Contoh satuan dan volume yang konsisten
- IT: 2 orang x 10 hari x 1 = 20 orang-hari. Harga per orang-hari. Jika menggunakan harga per jam, volume dan koefisien harus disesuaikan agar jam/hari tidak dihitung dua kali.
- Jasa: 3 kunjungan x 2 tenaga x 1 = 6 orang-kunjungan, bila kontrak memakai satuan tersebut.
- Konstruksi: 5 m x 4 m x 0,1 m = 2 m3. Untuk luas 5 x 4 x 1 = 20 m2. Bukaan/pengurangan volume harus sudah diperhitungkan dan didokumentasikan pada dasar volume; kalkulator ini hanya perkalian tiga faktor.
- Pengadaan: volume unit barang dikali harga per unit. Pengiriman/instalasi boleh sebagai item terpisah jika belum termasuk penawaran.
- Event: konsumsi 50 orang x 2 hari x 1 = 100 orang-hari, harga per orang-hari.
- Operasional: langganan 12 bulan x 1 unit x 1 = 12 unit-bulan.

## Harga langsung dan analisis sumber daya
Harga langsung berasal dari referensi yang dapat ditelusuri: penawaran vendor, kontrak pembanding, survei pasar atau daftar harga bertanggal. Referensi dalam aplikasi berupa teks/nomor dokumen, belum unggahan lampiran.

Analisis sumber daya/AHSP manual menggunakan material, tenaga kerja, alat atau jasa:
- Biaya dasar satu satuan pekerjaan = jumlah (koefisien sumber daya x harga satuan dasar).
- HSP sebelum pajak = pembulatan dua desimal dari biaya dasar x (1 + markup/100).
- Jumlah item = volume pekerjaan x HSP, dibulatkan satu kali ke rupiah.

Markup bukan angka wajib bawaan. Isikan sesuai dasar perhitungan yang dapat dipertanggungjawabkan. Jika markup memuat overhead/keuntungan, jangan menghitung overhead/keuntungan yang sama lagi sebagai item tambahan. Setiap sumber daya memiliki referensi HSD; tanggal dan referensi analisis utama dicatat di item.

## Rekap dan pajak
Subtotal = jumlah rupiah seluruh item.
Diskon = pembulatan(subtotal x diskon/100).
Dasar bersih = subtotal - diskon.
Pajak anggaran = pembulatan(dasar bersih x tarif efektif anggaran/100).
Cadangan = pembulatan(dasar bersih x persentase cadangan/100).
Total = dasar bersih + pajak anggaran + cadangan.

Tarif pajak tidak ditetapkan otomatis. Model satu tarif efektif atas dasar bersih ini adalah asumsi anggaran internal; bukan mesin perhitungan pajak faktur. Untuk transaksi campuran, dasar pengenaan khusus, harga termasuk pajak, atau beberapa jenis pajak, hitung tarif efektif berdasarkan perhitungan pajak terpisah yang telah diverifikasi dan catat pada Dasar pajak. Aplikasi belum menghitung PPh, DPP khusus, multi-tarif per item, atau kewajiban perpajakan secara otomatis. Jangan menambahkan pajak dua kali pada harga yang sudah termasuk pajak.

Cadangan dicatat terpisah dari biaya pekerjaan. Persentase perlu disertai risiko/asumsi; tidak ada simulasi Monte Carlo atau perhitungan probabilistik otomatis.

## Pembulatan dan batas numerik
Volume/faktor: maksimal 3 desimal. HSD/HSP: maksimal 2 desimal. Koefisien analisis: maksimal 6 desimal. Markup/persentase melalui formulir: 2 desimal. Pembulatan positif memakai half-up. Frontend memakai fixed-point untuk operasi biaya dan server memakai numeric PostgreSQL. Jumlah item dan total RAB format baru dibatasi Rp100 triliun. Nilai historis tidak diperbarui massal oleh migrasi.

## Acuan dan batas penerapan
- GAO-20-195G Cost Estimating and Assessment Guide: lingkup, struktur pekerjaan, asumsi, data/sumber harga, metode estimasi, risiko, dokumentasi dan pembaruan biaya aktual. Ini panduan praktik estimasi; bukan ketentuan hukum Indonesia.
  https://www.gao.gov/products/gao-20-195g
- Untuk konstruksi bidang PU: Permen PUPR 8/2023 dan SE DJBK 47/SE/Dk/2026 beserta lampiran yang sesuai bidang. Modul ini menyediakan pencatatan analisis; tidak mengimpor atau mengklaim seluruh koefisien AHSP resmi sudah terpasang. Referensi analisis, metode, gambar dan harga lokal harus dipilih dan diperiksa estimator.
  https://jdih.pu.go.id/detail-dokumen/PermenPUPR-nomor-8-tahun-2023-Pedoman-Penyusunan-Perkiraan-Biaya-Pekerjaan-Konstruksi-Bidang-Pekerjaan-Umum-dan-Perumahan-Rakyat
  https://binakonstruksi.pu.go.id/produk/produk-hukum/surat-edaran-direktur-jenderal-bina-konstruksi-nomor-47-se-dk-2026/

Belum mencakup seluruh proses pengadaan pemerintah/HPS, BoQ bertingkat, jadwal biaya time-phased/kurva S rencana, komitmen PO, multi-perusahaan, nilai tukar, perhitungan pajak sektoral otomatis atau tanda tangan elektronik. Grafik dashboard tetap realisasi kumulatif dan baseline saat ini, bukan kurva S rencana.
