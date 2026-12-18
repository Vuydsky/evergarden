# Evergarden v3 — Personal Finance Companion

Evergarden adalah website pencatatan keuangan pribadi dengan antarmuka responsif, tema light/dark, menu navigasi, grafik yang bisa disembunyikan, kategori luas, pencatatan cepat, anggaran, analisis, backup, dan opsi autentikasi + sinkronisasi cloud Supabase.

## Jalankan lokal

1. Ekstrak folder ini.
2. Buka folder di Visual Studio Code.
3. Jalankan `index.html` menggunakan ekstensi **Live Server** (disarankan), atau jalankan server statis lain.
4. Pilih **Coba dulu tanpa akun**. Saldo awal Rp0 dan tidak ada transaksi contoh.

Mode lokal otomatis menyimpan data di LocalStorage browser/perangkat. Data tidak otomatis berpindah ke HP lain. Gunakan backup JSON untuk memindahkan data.

## Supaya bisa dibuka melalui link dan data tersimpan online

Website statis perlu di-deploy ke hosting HTTPS, dan sinkronisasi lintas perangkat membutuhkan backend. Project ini menyediakan integrasi Supabase, tetapi pengguna perlu membuat project Supabase sendiri (paket gratis tersedia dengan batas pemakaian).

### A. Buat database Supabase

1. Buat project di https://supabase.com/ dan simpan password database dengan aman.
2. Buka **SQL Editor** pada project.
3. Salin seluruh isi `supabase-schema.sql`, jalankan sekali.
4. Di **Project Settings → API**, salin Project URL dan anon/publishable key. Jangan pernah menaruh `service_role` key di website.
5. Jika email confirmation aktif, konfirmasi email setelah signup. Untuk uji cepat bisa atur kebijakan konfirmasi di Authentication sesuai kebutuhan.

### B. Hubungkan Evergarden

1. Jalankan website.
2. Masuk sebagai guest → Pengaturan → Atur koneksi cloud.
3. Tempel Project URL dan anon/publishable key, lalu Simpan koneksi.
4. Keluar dari sesi guest, kembali ke layar masuk, lalu buat akun menggunakan email + password.
5. Setelah masuk, transaksi dan anggaran akan dimuat dari Supabase dan disinkronkan saat disimpan.

Kebijakan Row Level Security (RLS) pada SQL membatasi data sehingga pengguna hanya dapat mengakses baris miliknya.

### C. Deploy supaya punya URL publik

Pilihan mudah: Netlify atau Vercel.

**Netlify (manual):**
1. Buka https://app.netlify.com/drop
2. Seret folder `evergarden` yang berisi `index.html`, `styles.css`, `app.js`, `manifest.webmanifest`, `sw.js`, dan `supabase-schema.sql`.
3. Netlify akan memberi URL publik HTTPS. Kamu bisa mengubah nama site di Site settings.

**Vercel:** impor folder/repository project sebagai static site; tidak perlu build command, output directory adalah root (`.`).

Setelah deploy, buka URL dari HP. Browser modern bisa memasang website ke layar utama. Service worker/PWA bekerja melalui HTTPS atau localhost.

## Fitur saat ini

- Saldo awal Rp0, tidak ada data transaksi palsu.
- Ringkasan saldo, pemasukan, pengeluaran, selisih.
- Grafik arus kas 7/30/90 hari; bisa hide/show.
- Riwayat, pencarian, filter jenis dan waktu, hapus transaksi.
- Pencatatan manual + parser bahasa sederhana untuk nominal seperti `makan siang 25 ribu dan bensin 30 ribu`.
- Kategori 48 pengeluaran dan 18 pemasukan.
- Anggaran per kategori dan progress.
- Analisis pengeluaran kategori.
- Light/dark/system, profil nama, animasi halus, layout mobile.
- Backup dan restore JSON.
- Supabase Auth + database sinkronisasi setelah dikonfigurasi.
- PWA shell/offline cache untuk aset website.

## Batasan yang perlu diketahui

- AI percakapan generatif belum terhubung. Pencatatan cepat menggunakan aturan kata kunci di browser; bisa salah mengategorikan kalimat kompleks. Selalu periksa transaksi yang tercatat.
- WhatsApp Cloud API, OCR foto struk, notifikasi push, dan APK native belum dibuat.
- Cloud memerlukan project Supabase milikmu dan konfigurasi awal. Tanpa itu, mode lokal hanya menyimpan data pada browser/perangkat yang sama.
- Mode cloud memerlukan koneksi internet untuk sinkronisasi. Lakukan backup berkala.
- Ini MVP yang dapat dikembangkan, bukan audit keamanan/produk finansial tersertifikasi. Gunakan anon/publishable key saja di frontend; jangan pernah gunakan service_role key.
