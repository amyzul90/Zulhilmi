# Sistem Pengurusan Asrama SMK Tengku Kudin Raub

Website statik yang boleh dideploy ke GitHub Pages. Reka bentuk responsif dan mempunyai:

- Pendaftaran akaun sendiri dan log masuk
- Peranan Pelajar, Warden, Penyelia dan Pentadbir
- Pengurusan penghuni
- Aduan pelajar dan kemas kini status
- Laporan harian warden serta fungsi cetak
- Pengumuman asrama
- Mod demo menggunakan `localStorage`
- Sokongan Supabase untuk akaun sebenar

## 1. Uji dahulu

Buka `index.html` atau gunakan VS Code Live Server. Tekan **Lihat Mod Demo**.

## 2. Sambung Supabase untuk signup sebenar

1. Cipta projek di Supabase.
2. Buka **SQL Editor** dan jalankan kandungan `supabase.sql`.
3. Pergi ke **Project Settings > API**.
4. Salin **Project URL** dan **anon public key**.
5. Buka `config.js` dan isi:

```js
window.APP_CONFIG = {
  SUPABASE_URL: "URL_PROJEK_ANDA",
  SUPABASE_ANON_KEY: "ANON_KEY_ANDA"
};
```

6. Di Supabase, buka **Authentication > URL Configuration** dan masukkan alamat GitHub Pages sebagai Site URL, contohnya:

`https://namapengguna.github.io/nama-repository/`

> GitHub Pages sahaja tidak boleh menyimpan akaun dengan selamat. Supabase bertindak sebagai pangkalan data dan sistem log masuk.

## 3. Deploy ke GitHub Pages

1. Cipta repository baharu di GitHub, contoh `asrama-smk-tengku-kudin`.
2. Upload semua fail dan folder dalam projek ini ke bahagian utama repository.
3. Pergi ke **Settings > Pages**.
4. Pada **Build and deployment**, pilih **Deploy from a branch**.
5. Pilih branch `main` dan folder `/ (root)`, kemudian Save.
6. Tunggu 1–3 minit. GitHub akan memaparkan alamat website.

## Akaun pentadbir pertama

Daftar akaun melalui website. Kemudian di Supabase > Table Editor > `profiles`, ubah nilai `role` kepada `pentadbir` dan `status` kepada `aktif` untuk akaun pentadbir pertama.

## Nota keselamatan

Jangan letakkan `service_role key` dalam `config.js`. Hanya gunakan `anon public key`.
