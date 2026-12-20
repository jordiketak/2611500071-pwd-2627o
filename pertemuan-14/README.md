# PWD – Pertemuan 14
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
## D.4 Pemisahan Tombol Formulir Tambah dan Edit

**Hasil pemeriksaan formulir tambah:**

- Tombol Kirim: Ditampilkan
- Tombol Batal: Ditampilkan

**Hasil pemeriksaan formulir edit:**

- Tombol Simpan Perubahan: Ditampilkan
- Tautan Batal: Ditampilkan
- Tujuan tautan Batal: Sesuai (index.php#contact)

**Hasil pemeriksaan record tidak ditemukan:**

- Tombol pengiriman formulir: Tidak ditampilkan

**Catatan hasil pengujian:**

Pada mode tambah tombol Kirim dan Batal tampil. Pada mode edit dengan record yang ada tampil tombol Simpan Perubahan dan tautan Batal, dan tautan Batal mengarah kembali ke index.php#contact. Pada mode edit dengan ID yang tidak ada tombol pengiriman tidak tampil.

**Status:** Selesai

**Catatan kendala:**

Tidak ada

## E.1 Pemeriksaan Metode Permintaan

- Berkas: `index.php`
- Pemeriksaan: `$_SERVER["REQUEST_METHOD"] === "POST"`
- Kondisi pemeriksaan: Tetap tersedia
- Posisi pemeriksaan: Sebelum pemrosesan data formulir.

**Hasil pemeriksaan aktual:**

Blok pemrosesan formulir tetap diawali dengan `$errors = [];` dan pemeriksaan metode POST. Tidak ada kode metode permintaan baru yang ditambahkan.

**Status:** Selesai

## E.2 Pemeriksaan Aksi Formulir

- Berkas: `index.php`
- Variabel aksi: `$aksiForm`
- Nilai yang diizinkan: `tambah` dan `update`
- Pemeriksaan menggunakan: `in_array()`
- Penanganan aksi tidak valid: Session, redirect, dan `exit`.

**Hasil pemeriksaan aktual:**

Kode pemeriksaan aksi berada di dalam blok POST dan sebelum pengambilan data formulir. Nilai aksi yang diizinkan (tambah dan update) sama dengan nilai hidden input pada formulir. Jika aksi tidak valid, pesan kesalahan disimpan ke session, `blokir_form` diaktifkan, lalu redirect ke index.php#contact dan `exit`.

**Status:** Selesai

**Catatan kendala:**

Tidak ada

## E.3 Validasi Primary Key

- Berkas: `index.php`
- Variabel masukan: `$idInput`
- Variabel hasil validasi: `$idUpdate`
- Sumber nilai: `$_POST["id"]`
- Fungsi validasi: `FILTER_VALIDATE_INT`
- Batas minimum: `1`
- Penanganan primary key tidak valid: Session, redirect, dan `exit`.

**Hasil pemeriksaan aktual:**

Validasi primary key berada setelah pemeriksaan aksi dan sebelum pengambilan data formulir. Validasi hanya dijalankan untuk aksi update, bukan untuk aksi tambah.

**Status:** Selesai

## E.4 Pemeriksaan Penanganan Permintaan Tidak Valid

**Hasil pemeriksaan kode:**

- Aksi formulir tidak valid: Ditangani
- Primary key tidak valid: Ditangani
- Pesan kesalahan disimpan melalui session: Ya
- Redirect dilakukan: Ya
- Pemrosesan dihentikan menggunakan `exit`: Ya
- Urutan pemeriksaan: Sesuai

**Catatan hasil pemeriksaan:**

Urutan di dalam blok POST: ambil aksi, siapkan `$idUpdate`, cek aksi diizinkan, validasi primary key untuk update, lalu lanjut ke pengambilan data formulir. Setiap kondisi tidak valid diikuti `exit`.

**Status:** Selesai

**Catatan kendala:**

Tidak ada

## F.1 Pengambilan Data Masukan Formulir

- Berkas: `index.php`
- Sumber data: `$_POST`
- Data teks: nama, email, semester, tanggal, jenis pesan, program studi, dan pesan.
- Data checkbox: `minat`
- Pemeriksaan tipe data: `is_string()` dan `is_array()`
- Pembatasan pilihan checkbox: `HTML` dan `CSS`
- Penghapusan pilihan ganda: `array_unique()`

**Hasil pemeriksaan aktual:**

Seluruh elemen formulir diambil melalui `$_POST`. Data teks diperiksa dengan `is_string()` dan `trim()`, sedangkan checkbox diperiksa sebagai larik dan dibatasi pada nilai HTML dan CSS.

**Status:** Selesai

## F.2 Normalisasi Data Masukan

- Normalisasi teks: `trim()`
- Pembatasan checkbox: `in_array()` dengan nilai `HTML` dan `CSS`
- Penghapusan duplikasi: `array_unique()`
- Penyusunan ulang indeks: `array_values()`

**Hasil pemeriksaan aktual:**

Baris `$minatValid = array_values(array_unique($minatValid));` berada setelah proses foreach yang mengisi `$minatValid`, di dalam blok POST.

**Status:** Selesai

## F.3 Validasi Data Masukan

Validasi sisi peladen telah disesuaikan untuk memeriksa nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.

**Hasil pemeriksaan aktual:**

- Nama: Sesuai
- Email: Sesuai
- Semester: Sesuai
- Tanggal: Sesuai
- Jenis pesan: Sesuai
- Minat: Sesuai
- Program studi: Sesuai
- Pesan: Sesuai

**Status:** Selesai

**Catatan kendala:**

Tidak ada. Rangkaian validasi lama sudah diganti sehingga tidak ada pemeriksaan yang berjalan dua kali.

## F.4 Penyusunan Nilai Masukan

- Nama larik: `$oldInput`
- Jumlah elemen: 8
- Data yang disimpan: nama, email, semester, tanggal, jenis pesan, minat, program studi, dan pesan.

**Hasil pemeriksaan aktual:**

Larik `$oldInput` memuat delapan data formulir dan nama kuncinya sesuai dengan nama elemen formulir (semester memakai `$semesterForm`, minat memakai `$minatValid`).

**Status:** Selesai

## F.5 Penanganan Kesalahan Validasi

- Pemeriksaan kesalahan: `count($errors) > 0`
- Session pesan kesalahan: `$_SESSION["form_errors"]`
- Session nilai masukan: `$_SESSION["old_input"]`
- Penghapusan pesan keberhasilan sebelumnya: `unset($_SESSION["status_validasi"])`
- Proses penyimpanan hanya dilanjutkan jika tidak terdapat kesalahan.

**Hasil pemeriksaan aktual:**

Struktur percabangan berbentuk `if (count($errors) > 0) ... elseif ($aksiForm === "update") ... else ...`. Proses UPDATE berada di cabang elseif dan proses CREATE tetap di cabang else, sehingga keduanya hanya berjalan ketika `$errors` kosong.

**Status:** Selesai

**Catatan kendala:**

Tidak ada

## G.1 Pemeriksaan Keberadaan Record

- Berkas: `index.php`
- Variabel kueri: `$sqlCek`
- Tabel: `tbl_kontak_2611500071`
- Kondisi pencarian: `WHERE id = ?`
- Variabel statement: `$stmtCek`
- Variabel hasil pemeriksaan: `$recordAda`
- Parameter: `$idUpdate`
- Tipe parameter: `i`

**Hasil pemeriksaan aktual:**

Kueri `SELECT id FROM tbl_kontak_2611500071 WHERE id = ?` memakai prepared statement, parameter yang diikat adalah `$idUpdate` dengan tipe `i`, dan nilai id tidak digabung langsung ke SQL.

**Status:** Selesai

## G.2 Penyusunan Kueri UPDATE

- Nama tabel: `tbl_kontak_2611500071`
- Variabel kueri: `$sqlUpdate`
- Jumlah atribut yang diperbarui: 8
- Kondisi record: `WHERE id = ?`
- Penggabungan pilihan minat: `implode(", ", $minatValid)`

**Hasil pemeriksaan aktual:**

Kueri UPDATE memperbarui nama, email, semester, tanggal, jenis_pesan, minat, prodi, dan pesan pada satu tabel, dengan `id` sebagai kondisi. Variabel `$minat` dibentuk sebelum dipakai sebagai parameter.

**Status:** Selesai

## G.3 Persiapan Kueri UPDATE

- Fungsi: `mysqli_prepare()`
- Koneksi: `$koneksi`
- Kueri: `$sqlUpdate`
- Variabel statement: `$stmtUpdate`

**Hasil pemeriksaan aktual:**

`$stmtUpdate = mysqli_prepare($koneksi, $sqlUpdate);` ditempatkan tepat setelah deklarasi `$sqlUpdate`.

**Status:** Selesai

## G.4 Pengikatan Parameter UPDATE

- Fungsi: `mysqli_stmt_bind_param()`
- Statement: `$stmtUpdate`
- String tipe: `ssisssssi`
- Jumlah parameter: 9
- Primary key: `$idUpdate`

**Hasil pemeriksaan aktual:**

Terdapat sembilan placeholder pada kueri dan sembilan variabel yang diikat dengan urutan nama, email, semester, tanggal, jenis pesan, minat, prodi, pesan, lalu id. Tipe parameter `ssisssssi` sesuai.

**Status:** Selesai

## G.5 Eksekusi Kueri UPDATE

- Fungsi eksekusi: `mysqli_stmt_execute()`
- Statement: `$stmtUpdate`
- Pesan keberhasilan: `$_SESSION["status_validasi"]`
- Pesan kegagalan: `$_SESSION["form_errors"]`
- Pemertahanan nilai masukan: `$_SESSION["old_input"]`
- Penutupan statement: `mysqli_stmt_close()`

**Hasil pemeriksaan aktual:**

Eksekusi dipanggil setelah parameter diikat. Jika berhasil, pesan keberhasilan disimpan dan pesan kesalahan serta nilai masukan lama dihapus. Jika gagal, pesan kegagalan dan nilai masukan disimpan ke session. Statement ditutup setelahnya.

**Status:** Selesai

## G.6 Penanganan Hasil dan Kegagalan UPDATE

**Hasil pemeriksaan kode:**

- Record tidak ditemukan atau tidak dapat diperiksa: Ditangani
- Kueri UPDATE gagal disiapkan: Ditangani
- Eksekusi UPDATE gagal: Ditangani
- Eksekusi UPDATE berhasil: Ditangani
- Nilai masukan dipertahankan ketika gagal: Ya
- Statement ditutup: Ya
- Kode CREATE P13 tetap dipertahankan: Ya

**Catatan hasil pemeriksaan:**

Struktur cabang UPDATE: cek record, lalu jika tidak ada simpan pesan kesalahan, jika ada siapkan UPDATE, ikat parameter, eksekusi, tutup statement. Jika persiapan statement gagal, pesan "Kueri UPDATE gagal disiapkan." disimpan. Cabang else (CREATE/INSERT dari baseline) tetap ada dan tidak diganti.

**Status:** Selesai

**Catatan kendala:**

Tidak ada

## H.1 Pola PRG

- Metode pengiriman formulir: POST
- Metode setelah redirect: GET
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`
- Penyimpanan pesan sementara: Session

**Hasil pemeriksaan aktual:**

Formulir tambah dan edit memakai `method="post"`, pemrosesan POST dilakukan sebelum bagian HTML ditampilkan, dan setelah diproses browser diarahkan ke halaman GET dengan `header()` lalu `exit`.

**Status:** Selesai

## H.2 Penentuan Tujuan Redirect

- Variabel pemeriksaan: `$updateGagal`
- Kondisi: Aksi `update` dan terdapat pesan kesalahan pada session.
- Tujuan ketika UPDATE gagal: `index.php?id={id}#contact`
- Tujuan ketika UPDATE berhasil: `index.php#contact`
- Fungsi redirect: `header()`
- Penghentian pemrosesan: `exit`

**Hasil pemeriksaan aktual:**

Redirect lama di akhir blok POST sudah diganti dengan `$updateGagal` dan `$tujuan`, sehingga hanya ada satu `header()` redirect pada akhir blok.

**Status:** Selesai

## H.3 Pemertahanan Konteks Edit

**Hasil pemeriksaan kode:**

- Kondisi kegagalan UPDATE: Sesuai
- Primary key disertakan pada tujuan redirect ketika gagal: Ya
- Tujuan redirect ketika gagal: `index.php?id={id}#contact`
- Tujuan redirect ketika berhasil: `index.php#contact`

**Catatan hasil pemeriksaan:**

Kegagalan validasi, record tidak ditemukan, kegagalan persiapan statement, dan kegagalan eksekusi UPDATE semuanya menyimpan pesan ke `$_SESSION["form_errors"]`, sehingga pengguna dikembalikan ke formulir edit dengan id yang sama.

**Status:** Selesai

## H.4 Penampilan Flash Message

- Variabel pesan kesalahan: `$errors`
- Variabel pesan keberhasilan: `$statusValidasi`
- Tampilan pesan kesalahan: `form-feedback-error`
- Tampilan pesan keberhasilan: `form-feedback-success`
- Fungsi penanganan keluaran: `bersihkan()`

**Hasil pemeriksaan aktual:**

- Pesan kesalahan: Tersedia
- Pesan keberhasilan: Tersedia
- Posisi pesan: Sebelum formulir

**Status:** Selesai

## H.5 Pengelolaan Flash Message dan Session

**Hasil pemeriksaan aktual:**

- Pengambilan `form_errors`: Sesuai
- Pengambilan `status_validasi`: Sesuai
- Pengambilan `old_input`: Sesuai
- Pemeriksaan `hasOldInput`: Sesuai
- Pengambilan `blokir_form`: Sesuai
- Penghapusan session setelah diambil: Sesuai

**Status:** Selesai

**Catatan kendala:**

Tidak ada. Nilai `$blokirForm` diambil sebelum `unset($_SESSION["blokir_form"])` dijalankan.

## I.1 Penyimpanan Nilai Masukan ke Session

**Hasil pemeriksaan kode:**

- Validasi gagal: Tersedia
- Record tidak ditemukan: Tersedia
- Kueri UPDATE gagal disiapkan: Tersedia
- Eksekusi UPDATE gagal: Tersedia

**Catatan hasil pemeriksaan:**

`$_SESSION["old_input"] = $oldInput;` ada pada setiap kondisi kegagalan tersebut, di dalam penanganan kegagalan, bukan di luar kondisi.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**

Tidak ada

## I.2 Pengambilan Nilai Masukan dari Session

**Hasil pemeriksaan kode:**

- Pengambilan `$oldInput`: Sesuai
- Deklarasi `$hasOldInput`: Sesuai
- Penghapusan `$_SESSION["old_input"]`: Sesuai
- Urutan penempatan kode: Sesuai

**Catatan hasil pemeriksaan:**

`$oldInput` diambil dari session, `$hasOldInput = isset($_SESSION["old_input"]);` ditambahkan tepat setelahnya, dan penghapusan session dilakukan setelah pengambilan. Semuanya berada sebelum penentuan sumber nilai formulir.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**

Tidak ada

## I.3 Penentuan Sumber Nilai Formulir

**Hasil pemeriksaan kode:**

- `$nilaiForm` menggunakan `$dataEdit` ketika record ditemukan dan tidak terdapat old input: Sesuai
- `$nilaiForm` menggunakan `$oldInput` ketika old input tersedia: Sesuai
- `$minatForm` menggunakan sumber nilai yang sesuai: Sesuai

**Catatan hasil pemeriksaan:**

Kode `$nilaiForm` dan `$minatForm` sudah diganti memakai kondisi `$recordDitemukan && !$hasOldInput`, dan ditempatkan setelah pengambilan nilai session.

**Status pemeriksaan:** Sesuai

**Catatan kendala:**

Tidak ada

## I.4 Pengujian Pemertahanan Nilai Formulir

**Data record yang diuji:**

- ID record: 2

**Hasil pengujian:**

| Elemen formulir      | Hasil tampilan |
| -------------------- | -------------- |
| Nama                 | Sesuai         |
| Email                | Sesuai         |
| Semester             | Sesuai         |
| Tanggal              | Sesuai         |
| Radio jenis pesan    | Sesuai         |
| Checkbox minat       | Sesuai         |
| Select program studi | Sesuai         |
| Pesan                | Sesuai         |

**Catatan hasil pengujian:**

Record ID 2 dibuka lewat tautan Edit, semester diubah menjadi 0, lalu Simpan Perubahan diklik. Pesan "Semester harus berupa angka 1 sampai 14." tampil dan kembali ke index.php?id=2#contact, dan seluruh isian formulir (termasuk radio, checkbox, dan select) tetap menampilkan nilai yang dikirim sebelumnya.

**Status pengujian:** Berhasil

**Catatan kendala:**

Tidak ada

## I.5 Pengujian Primary Key dan Record Tidak Ditemukan

**Hasil pengujian primary key tidak valid:**

- ID yang diuji: abc dan 0
- Pesan kesalahan: Ditampilkan ("ID data tidak valid.")
- Tombol pengiriman: Tidak ditampilkan

**Hasil pengujian record tidak ditemukan:**

- ID yang diuji: 9999
- Pesan kesalahan: Ditampilkan ("Data dengan ID tersebut tidak ditemukan.")
- Formulir edit: Ditampilkan
- Tombol Simpan Perubahan: Tidak ditampilkan

**Catatan hasil pengujian:**

Alamat index.php?id=abc#contact dan index.php?id=0#contact menampilkan "ID data tidak valid.", sedangkan index.php?id=9999#contact menampilkan "Data dengan ID tersebut tidak ditemukan." tanpa tombol Simpan Perubahan.

**Status pengujian:** Berhasil

**Catatan kendala:**

Tidak ada

## J.1 Pemisahan Aksi Formulir

**Hasil pemeriksaan formulir tambah:**

- Nilai `aksi`: tambah
- Primary key: Tidak dikirimkan

**Hasil pemeriksaan formulir edit:**

- Nilai `aksi`: update
- Primary key: 2 (ID record yang diperiksa)

**Hasil pemeriksaan record tidak ditemukan:**

- Aksi UPDATE: Tidak dikirimkan
- Primary key UPDATE: Tidak dikirimkan

**Catatan hasil pemeriksaan:**

Pemeriksaan lewat View page source: mode tambah mengirim aksi=tambah tanpa id, mode edit pada record ID 2 mengirim aksi=update dan id=2, dan mode edit dengan ID yang tidak ada tidak mengirim input aksi maupun id.

**Status:** Selesai

## J.2 Pemastian Formulir Edit Berdasarkan Record

**Hasil pemeriksaan record ditemukan:**

- Data awal formulir: Ditampilkan
- Tombol Simpan Perubahan: Ditampilkan
- Tautan Batal: Ditampilkan

**Hasil pemeriksaan record tidak ditemukan:**

- Pesan data tidak ditemukan: Ditampilkan
- Tombol pengiriman formulir: Tidak ditampilkan

**Hasil pemeriksaan mode tambah:**

- Tombol Kirim: Ditampilkan
- Tombol Batal: Ditampilkan

**Catatan hasil pengujian:**

Tautan Batal pada mode edit mengarahkan ke index.php#contact.

**Status:** Selesai

## J.3 Penerapan dan Pengujian Kondisi Penampilan Formulir

- Kondisi penampilan: `if (!$blokirForm)`
- Pengujian kondisi normal: Formulir ditampilkan
- Pengujian sementara `$blokirForm = true`: Formulir disembunyikan
- Setelah perintah sementara dihapus: Formulir ditampilkan
- Perintah pengujian sementara: Sudah dihapus

**Catatan hasil pengujian:**

Kondisi `<?php if (!$blokirForm): ?>` dipasang sebelum tag `<form>` dan `<?php endif; ?>` tepat setelah `</form>`. Pada pengujian sementara dengan `$blokirForm = true;` formulir tidak tampil, dan setelah baris itu dihapus formulir tampil kembali.

**Status:** Selesai

## J.4 Verifikasi Hasil UPDATE melalui READ

**Data record yang diuji:**

- ID record: 2
- Perubahan: kolom Pesan diubah menjadi "tes update P14"

**Hasil pengujian:**

- Proses UPDATE: Berhasil
- Pesan keberhasilan: Ditampilkan ("Perubahan data berhasil disimpan.")
- Data terbaru pada READ: Ditampilkan
- Kesesuaian data hasil READ: Sesuai

**Catatan hasil pengujian:**

Record ID 2 dibuka lewat tautan Edit, pesan diubah menjadi "tes update P14", lalu Simpan Perubahan diklik. Browser diarahkan ke index.php#contact (PRG), pesan keberhasilan tampil, dan pada daftar Data Kontak dari Basis Data record ID 2 menampilkan pesan terbaru. Data record lain tidak berubah.

**Status:** Berhasil

**Catatan kendala:**

Tidak ada

## K. Penugasan Pertemuan 14

Hasil akhir P14 yang telah diterapkan:

1. Penerimaan data perubahan melalui metode POST dengan pemeriksaan aksi formulir dan validasi primary key.
2. Validasi dan normalisasi data masukan di sisi peladen sebelum proses penyimpanan.
3. Penyimpanan perubahan data menggunakan operasi UPDATE pada satu tabel dengan MySQLi Prepared Statement.
4. Pemeriksaan keberadaan record berdasarkan primary key sebelum menjalankan UPDATE.
5. Penerapan pola Post-Redirect-Get (PRG) dan flash message setelah proses UPDATE.
6. Pemertahanan dan penampilan kembali nilai masukan sebelumnya ketika validasi atau proses UPDATE gagal.
7. Pemisahan aksi formulir tambah dan edit serta pemeliharaan fungsionalitas CREATE dan READ.
8. Verifikasi hasil perubahan data melalui operasi READ.

Ekspor basis data `db_pwd_2611500071` disimpan dalam berkas `db_pwd_2611500071.sql` di direktori pertemuan-14. Penghapusan data (DELETE) tidak termasuk dalam P14.
