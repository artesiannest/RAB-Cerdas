# RAB Cerdas: GitHub Pages + Supabase

Versi ini menggunakan Supabase Auth, database, RLS dan RPC. Tidak memerlukan Node.js, PowerShell, Neon CLI, Render atau Edge Functions untuk fitur RAB yang tersedia.

1. Buka https://supabase.com/dashboard dan buat/pilih proyek khusus RAB. Tunggu sampai siap.
2. Buka SQL Editor > New query. Buka supabase/schema.sql dari ZIP menggunakan Notepad, salin seluruh isinya, tempel di SQL Editor lalu Run. Ini membuat tabel rabin_profiles dan rabin_projects, kebijakan RLS, serta fungsi validasi penyimpanan. Jangan memakai schema Neon pada Supabase.
3. Buka Authentication > Users. Gunakan Add user/Create user untuk membuat akun admin dengan email dan kata sandi Anda. Pastikan email akun sudah dikonfirmasi (Auto Confirm jika tersedia).
4. Buka supabase/akun.sql. Ganti GANTI_EMAIL_ADMIN@perusahaan.com dengan email akun admin tadi. Salin ke SQL Editor dan Run. Pastikan email benar; query yang tidak menemukan akun tidak akan memberi role.
5. Periksa Table Editor > rabin_profiles: akun harus tercantum dengan role admin dan active=true. Jangan melewati langkah ini; user Auth saja belum memiliki akses aplikasi.
6. Salin Project URL dari dialog Connect/API settings dan publishable key dari pengaturan API Keys. Legacy anon key juga dapat digunakan. Jangan gunakan secret key atau service_role pada frontend.
7. Edit config.js:

```javascript
window.RAB_CONFIG = {
  mode: 'supabase',
  company: 'PT. Simple Code Studio',
  supabaseUrl: 'https://PROJECT_REF.supabase.co',
  publishableKey: 'PASTE_PUBLISHABLE_KEY_ANDA'
};
```

8. Pada repository GitHub Public untuk RAB, unggah hanya index.html, style.css, app.js, config.js dan .nojekyll dari paket ini langsung di root. Jika mengganti instalasi Neon, timpa keempat file frontend tersebut. Backend Neon tidak dipakai oleh versi ini.
9. Settings > Pages > Deploy from a branch > main > /(root) > Save. Tunggu deployment selesai, lalu buka URL yang diberikan GitHub.
10. Login memakai akun yang dibuat pada langkah 3. Buat proyek, tambah rincian kebutuhan dan anggaran, simpan, lalu refresh. Login dari HP dengan akun sama; proyek yang sama harus muncul.
11. Untuk akun tambahan, buat user melalui Authentication > Users dahulu, lalu daftarkan profil dengan contoh pada supabase/akun.sql. Role yang didukung: admin, pm, finance, viewer. Jangan menyimpan password ke tabel profil.
12. Jika aplikasi hanya untuk internal, nonaktifkan pendaftaran pengguna baru melalui konfigurasi Auth. Tidak tersedia formulir signup publik dalam aplikasi ini. URL halaman login dapat diakses publik; data tetap membutuhkan akun aktif.

## Verifikasi role
- Admin/PM: membuat proyek draf, mengisi komponen, mengajukan RAB.
- Admin: menyetujui atau mengembalikan pengajuan.
- Finance: mencatat realisasi pada RAB disetujui.
- Viewer: membaca proyek dan laporan.
- PM hanya mengubah proyek miliknya, sedangkan semua akun aktif dalam workspace dapat membaca proyek perusahaan.

## Jika gagal
- Konfigurasi belum diisi: periksa config.js lalu upload ulang file tersebut.
- Invalid login credentials: periksa email/password akun Authentication, bukan akun demo.
- Akun belum diberi akses: periksa rabin_profiles dan active=true.
- relation/function not found: jalankan schema.sql di proyek Supabase yang sama dengan config.js.
- Data sudah berubah: klik Perbarui data sebelum mencoba simpan kembali.
- Tampilan masih lama: Ctrl+Shift+R.

Data Neon tidak dipindahkan otomatis. Database Neon yang sudah ada tidak diubah atau dihapus. Jika RAB sudah pernah menggunakan Supabase dengan skema ini, pakai proyek Supabase yang sama untuk mengakses data sebelumnya. Cadangkan data sebelum menjalankan perubahan pada database aktif.

## Akun demo pada halaman login
Halaman login menampilkan demosys@gmail.com / Demo123!. Ini adalah keterangan login; buat akun tersebut terlebih dahulu melalui Authentication > Users lalu beri profil rabin_profiles dengan role yang sesuai melalui SQL Editor. Menampilkan kredensial tidak otomatis membuat user Supabase.

## Pembaruan login login2
Upload ulang index.html, app.js dan style.css langsung ke root repository, lalu tunggu deployment GitHub Pages selesai dan tekan Ctrl+Shift+R. index.html memakai versi URL aset baru untuk menghindari cache JS/CSS lama. Jangan menimpa config.js yang sudah terhubung. Akun demo lokal admin sekarang sama dengan keterangan cloud: demosys@gmail.com / Demo123!. Akun cloud tetap harus dibuat di Supabase.
