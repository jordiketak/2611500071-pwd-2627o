# pertemuan 10

pada P10, yang saya lakukan adalah:

1.  menyalin bahan artefak pertemuan 09, sebagai baseline pertemuan 10 dan menguji tampilan http://localhost/pwd/2611500071-pwd-2627o/pertemuan-10/ dimana hasilnya masih sama dengan bahan artefak pertemuan 09.
2. menjalankan Laragon dengan klik Start All, hasilnya Apache dan MySQL sudah started.
3. membuka phpMyAdmin di http://localhost/phpmyadmin/ dengan username root dan password dikosongkan, hasilnya bisa masuk dan daftar database tampil.
4. analisis data formulir Kontak ada 8 data: nama, email, semester, tanggal, jenis_pesan, minat[], prodi, dan pesan. data minat bisa lebih dari satu (HTML dan CSS), jadi disimpan dalam satu kolom minat sebagai teks dipisah koma, contohnya HTML, CSS.
5. membuat database db_pwd_2611500071 lewat menu Databases di phpMyAdmin, hasilnya database muncul di panel kiri.
6. membuat tabel tbl_kontak_2611500071 dengan 9 kolom: id (INT, PRIMARY, AUTO_INCREMENT), nama (VARCHAR 50), email (VARCHAR 255), semester (TINYINT), tanggal (DATE), jenis_pesan (VARCHAR 20), minat (VARCHAR 50), prodi (VARCHAR 2), dan pesan (VARCHAR 300).
   - waktu mengisi form pembuatan tabel, saya tidak sengaja menekan Enter sebelum selesai mengisi, jadi pengisian tidak lengkap.
   - perbaikannya, tabel dibuat ulang lewat tab SQL dengan perintah DROP TABLE IF EXISTS lalu CREATE TABLE, dengan 9 kolom yang sama. tabelnya dibuat lewat perintah SQL, bukan lewat form.
7. memeriksa struktur tabel di tab Structure, hasilnya ada 9 kolom. lalu menjalankan DESCRIBE tbl_kontak_2611500071, hasilnya kolom id punya Key PRI dan Extra auto_increment.
8. memasukkan 1 data contoh lewat tab Insert (id dikosongkan): nama Jordi Prayuda, email jordi@gmail.com, semester 2, tanggal 2026-11-20, jenis_pesan saran, minat HTML, CSS, prodi TI, pesan "Halo, ini data contoh P10". hasilnya muncul "1 row inserted".
9. memeriksa data lewat tab Browse, hasilnya id terbentuk otomatis menjadi 1. ada 1 kesalahan: kolom email tertulis jordigmail.com (tanda @ hilang). saya perbaiki lewat Edit menjadi jordi@gmail.com, hasilnya muncul "1 row affected" dan setelah Browse lagi email sudah benar.
10. mengekspor database lewat tab Export dengan metode Quick dan format SQL, hasilnya file db_pwd_2611500071.sql. file tersebut dipindahkan dari Downloads ke folder pertemuan-10.
11. memeriksa isi file db_pwd_2611500071.sql di VS Code, hasilnya ada perintah CREATE TABLE tbl_kontak_2611500071 dan INSERT INTO dengan data jordi@gmail.com.