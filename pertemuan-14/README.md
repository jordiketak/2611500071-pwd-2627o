# PWD – Pertemuan 14 (UPDATE II)
## Identitas Pengembangan
- Mata kuliah: Pemrograman Web Dasar
- Pertemuan: 14
- Topik: CRUD – UPDATE II: Validasi dan Penyimpanan Perubahan Data
- Direktori pengembangan: `pertemuan-14/`
- Baseline: Kode final P13
## Ruang Lingkup P14
Pengembangan P14 melanjutkan aplikasi P13 dengan menambahkan proses validasi dan penyimpanan
perubahan data melalui operasi UPDATE pada tabel `tbl_kontak_nim`.
Ruang lingkup pengembangan meliputi:
1. Pemrosesan formulir edit menggunakan metode POST.
2. Validasi primary key dan data masukan di sisi peladen.
3. Normalisasi masukan sebelum penyimpanan.
4. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
5. Penerapan PRG dan flash message berbasis session.
6. Pemertahanan nilai masukan ketika validasi atau UPDATE tidak berhasil.
7. Pengujian UPDATE dan verifikasi hasil melalui READ.
8. Dokumentasi dan pengelolaan perkembangan kode menggunakan Git/GitHub.
Operasi CREATE dan READ dari P13 tetap dipertahankan. Operasi DELETE tidak termasuk dalam pembahasan
P14.
## Catatan Tahapan Pengembangan
**Tahap A – Pendahuluan**
- Posisi P14: Melanjutkan proses UPDATE dari pemilihan data dan formulir edit pada P13.
- Fokus pengembangan: Validasi dan penyimpanan perubahan data.
- Status: Ruang lingkup pengembangan telah dipahami.
- Perubahan kode: Belum dilakukan pada tahap ini.
## B.1 Pemeriksaan Artefak P13
- Direktori sumber: `pertemuan-13/`
- Status aplikasi: [Dapat dijalankan]
- Tampilan profil dan navigasi: [Berfungsi]
- Fitur READ: [Data berhasil ditampilkan]
- Formulir edit: [Data record berhasil ditampilkan]
- Fitur CREATE: [Berhasil]
**Catatan hasil pemeriksaan:**
[semua nya normal tidak ada kendala/masalah]
**Status pemeriksaan:** [Berhasil]
**Catatan kendala:**
[tidak ada kendala]
## B.2 Pemeriksaan Struktur Direktori dan Lingkungan Pengembangan

**Lokasi direktori proyek:**

`C:\laragon\www\pwd\2611500071-pwd-2627o\pertemuan-14\`

**Hasil pemeriksaan struktur direktori:**

- `index.php`: Tersedia
- `fungsi.php`: Tersedia
- `koneksi.php`: Tersedia
- `script.js`: Tersedia
- `style.css`: Tersedia
- `README.md`: Tersedia
- `db_pwd_2611500071.sql`: Belum ada, akan dibuat lewat ekspor di akhir P14
- Direktori `img/` dan berkas `foto-profil.jpg`: Tersedia

**Hasil pemeriksaan layanan:**

- Apache: Berjalan
- MySQL: Berjalan

**Alamat aplikasi P14:**

`http://localhost/pwd/2611500071-pwd-2627o/pertemuan-14/`

**Hasil pengujian aplikasi:**

- Halaman utama: Dapat diakses
- Tampilan profil dan navigasi: Sesuai
- Penyajian data kontak: Data berhasil ditampilkan

**Catatan hasil pemeriksaan:**

Struktur direktori pertemuan-14 sudah sesuai dengan susunan di modul, Apache dan MySQL berjalan, dan aplikasi P14 dapat diakses melalui localhost dengan tampilan yang sama seperti P13.

**Status pemeriksaan:** Berhasil

**Catatan kendala:**

Tidak ada
## B.3 Pemeriksaan Basis Data dan Tabel Kontak

- Nama basis data: `db_pwd_2611500071`
- Nama tabel: `tbl_kontak_2611500071`
- Atribut primary key: `id`
- Tipe data `id`: INT
- `AUTO_INCREMENT`: Ya
- Record kontak tersedia di tab Browse untuk data uji

**Hasil pemeriksaan:**

- Basis data tersedia: Ya
- Tabel kontak tersedia: Ya
- Struktur atribut sesuai: Ya (9 kolom: id, nama, email, semester, tanggal, jenis_pesan, minat, prodi, pesan)
- Primary key dan `AUTO_INCREMENT` sesuai: Ya
- Record kontak tersedia: Ya

**Catatan hasil pemeriksaan:**

Basis data dan tabel kontak dari P13 masih ada dan tidak perlu diimpor ulang. Struktur tabel sesuai, dan record di tab Browse bisa dipakai sebagai data uji untuk UPDATE.

**Status pemeriksaan:** Berhasil

**Catatan kendala:**

Tidak ada
## C. Pemahaman Alur Validasi dan Penyimpanan Perubahan Data

Materi yang telah dipelajari:

1. Alur UPDATE tahap kedua.
2. Pengiriman data formulir edit menggunakan POST.
3. Pemeriksaan metode permintaan dan aksi formulir.
4. Validasi primary key sebelum UPDATE.
5. Normalisasi dan validasi data masukan.
6. Penyimpanan perubahan menggunakan MySQLi Prepared Statement.
7. Pola Post-Redirect-Get (PRG) dan flash message.
8. Pemertahanan nilai masukan menggunakan session.
9. Verifikasi perubahan melalui operasi READ.

**Hasil pemahaman:**

Pada P14 formulir edit mengirim data lewat POST bersama aksi "update" dan id record. PHP memeriksa metode dan aksi, memvalidasi id (FILTER_VALIDATE_INT minimal 1), merapikan data pakai trim, lalu memvalidasi tiap field. Kalau valid dan record ada, data disimpan dengan UPDATE prepared statement (WHERE id = ?). Setelah itu PHP redirect (PRG) dan menampilkan flash message dari session. Kalau gagal, nilai masukan disimpan di session supaya form tidak perlu diisi ulang. Hasil perubahan dicek lewat READ di daftar kontak.

**Status pembelajaran:** Selesai

**Perubahan kode:** Belum ada. Pembahasan bagian C berfokus pada pemahaman konsep dan alur pengembangan P14.
## D.1 Pemeriksaan Struktur Formulir Edit

- Berkas yang diperiksa: `index.php`
- Elemen formulir: `#contactForm`
- Metode formulir: `POST`
- Tujuan pengiriman: `index.php`
- Pencegahan pengiriman pada mode edit: Ditemukan
- Data lama pada formulir edit: Ditampilkan
- Tombol formulir tambah: Tersedia

**Hasil pemeriksaan aktual:**

Pada mode edit (index.php?id=2#contact) formulir terisi data lama dan masih memakai onsubmit="return false;" jadi belum bisa mengirim perubahan. Pada mode tambah tombol Kirim dan Batal tetap tampil.

**Status pemeriksaan:** Selesai
## D.2 Mengaktifkan Pengiriman Formulir Edit

- Berkas: `index.php`
- Lokasi perubahan: Elemen pembuka `#contactForm`
- Metode pengiriman: `POST`
- Atribut `onsubmit="return false;"`: Sudah dihapus

**Hasil pemeriksaan aktual:**

Kondisi onsubmit="return false;" pada tag form sudah dihapus, class form-edit/form-tambah dan data-validation="contact" untuk mode tambah tetap dipertahankan.

**Status:** Selesai

**Catatan:** Pengiriman formulir telah diaktifkan. Informasi aksi dan primary key akan ditambahkan pada tahap berikutnya.
## D.3 Menambahkan Aksi Formulir dan Primary Key

- Berkas: `index.php`
- Lokasi penambahan: Setelah elemen pembuka `<form>` di dalam #contactForm (di file saya `form-feedback` letaknya lebih bawah, jadi ditaruh langsung setelah tag form).
- Input tersembunyi `aksi`: Sudah ditambahkan
- Input tersembunyi `id` pada mode edit: Sudah ditambahkan

**Hasil pemeriksaan formulir edit:**

- Nilai `aksi`: update
- Nilai `id`: 2 (record yang diperiksa)

**Hasil pemeriksaan formulir tambah:**

- Nilai `aksi`: tambah

**Status:** Selesai

**Catatan kendala:**

Tidak ada