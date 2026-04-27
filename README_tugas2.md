# Tugas 2 - Desain Database Lengkap

## Deliverables

1. `60324084_fadilahzahradwikinanti_database.sql`
2. `60324084_fadilahzahradwikinanti_ERD.mmd`
3. Folder `images/` berisi screenshot struktur tabel, data tabel, dan hasil query JOIN

## Cakupan Tugas yang Sudah Dipenuhi

1. CREATE DATABASE dan USE database
2. CREATE TABLE:
	- kategori_buku
	- penerbit
	- buku
	- rak (bonus)
3. Modifikasi struktur buku dari kolom teks/enum ke foreign key
4. Insert data:
	- 5 kategori
	- 5 penerbit
	- 15 buku dengan relasi benar
5. Query wajib:
	- JOIN buku + kategori + penerbit
	- jumlah buku per kategori
	- jumlah buku per penerbit
	- detail lengkap buku (kategori + penerbit + rak)
6. Bonus:
	- tabel rak
	- soft delete (`deleted_at`) di semua tabel
	- stored procedure (`sp_tambah_buku`, `sp_soft_delete_buku`)

## Cara Eksekusi SQL

1. Buka MySQL CLI atau phpMyAdmin.
2. Jalankan file `60324084_fadilahzahradwikinanti_database.sql`.
3. Pastikan database `perpustakaan_tugas2_60324084` terbentuk.

## Query untuk Verifikasi

### Struktur tabel

```sql
SHOW TABLES;
DESC kategori_buku;
DESC penerbit;
DESC rak;
DESC buku;
```

### Data setiap tabel

```sql
SELECT * FROM kategori_buku;
SELECT * FROM penerbit;
SELECT * FROM rak;
SELECT * FROM buku;
```

### Query JOIN tugas

Gunakan query Q1-Q4 yang sudah disediakan di file SQL.

## Dokumentasi Gambar

### Book Entity (Tabel buku)

![Book Entity - Struktur tabel buku](images/5.png)

### Semua Gambar pada Folder images

#### Struktur Tabel

![Struktur tabel - show tables](images/1.png)
![Struktur tabel - desc kategori_buku](images/2.png)
![Struktur tabel - desc penerbit](images/3.png)
![Struktur tabel - desc rak](images/4.png)
![Struktur tabel - desc buku](images/5.png)

#### Data Tabel

![Data tabel kategori_buku](images/6.png)
![Data tabel penerbit](images/7.png)
![Data tabel rak](images/8.png)
![Data tabel buku bagian 1](images/9.png)
![Data tabel buku bagian 2](images/10.png)

#### Hasil Query JOIN

![JOIN buku kategori penerbit](images/11.png)
![Jumlah buku per penerbit](images/12.png)
![Detail lengkap buku kategori penerbit rak](images/13.png)

## Export ERD

1. Buka file `60324084_fadilahzahradwikinanti_ERD.mmd`.
2. Copy seluruh isi ke Mermaid Live Editor.
3. Export sebagai PNG atau PDF sesuai instruksi tugas.

## Upload ke GitHub (Repo: tugas2sqldatabase)

Jalankan dari folder project ini:

```bash
git init
git add .
git commit -m "feat: tugas 2 desain database perpustakaan lengkap"
git branch -M main
git remote add origin https://github.com/<username>/tugas2sqldatabase.git
git push -u origin main
```

Catatan: Ganti `<username>` dengan username GitHub Anda.
