SET NAMES utf8mb4;

DROP DATABASE IF EXISTS perpustakaan_tugas2_60324084;
CREATE DATABASE perpustakaan_tugas2_60324084
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE perpustakaan_tugas2_60324084;

-- =========================================================
-- 1) MASTER TABLE
-- =========================================================

CREATE TABLE kategori_buku (
    id_kategori INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50) NOT NULL UNIQUE,
    deskripsi TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME NULL
) ENGINE=InnoDB;

CREATE TABLE penerbit (
    id_penerbit INT AUTO_INCREMENT PRIMARY KEY,
    nama_penerbit VARCHAR(100) NOT NULL,
    alamat TEXT,
    telepon VARCHAR(15),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME NULL
) ENGINE=InnoDB;

-- Bonus: tabel rak
CREATE TABLE rak (
    id_rak INT AUTO_INCREMENT PRIMARY KEY,
    kode_rak VARCHAR(20) NOT NULL UNIQUE,
    lokasi VARCHAR(100) NOT NULL,
    keterangan TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME NULL
) ENGINE=InnoDB;

-- =========================================================
-- 2) DATA MASTER
-- =========================================================

INSERT INTO kategori_buku (nama_kategori, deskripsi) VALUES
('Programming', 'Buku pemrograman, framework, dan coding practice'),
('Database', 'Buku SQL, desain basis data, dan optimasi query'),
('Web Design', 'Buku UI, UX, dan desain antarmuka web'),
('Networking', 'Buku jaringan komputer, cloud, dan keamanan jaringan'),
('Data Science', 'Buku analisis data, statistik, dan machine learning');

INSERT INTO penerbit (nama_penerbit, alamat, telepon, email) VALUES
('Informatika', 'Jl. Merdeka No. 10, Bandung', '0221234567', 'cs@informatika.co.id'),
('Graha Ilmu', 'Jl. Kaliurang No. 99, Yogyakarta', '0274456789', 'info@grahailmu.co.id'),
('Andi', 'Jl. Beo No. 38-40, Yogyakarta', '0274567890', 'marketing@andi.co.id'),
('Erlangga', 'Jl. H. Baping Raya No. 100, Jakarta', '0217654321', 'support@erlangga.co.id'),
('Deepublish', 'Jl. Rajawali No. 3, Sleman', '0274888999', 'halo@deepublish.co.id');

INSERT INTO rak (kode_rak, lokasi, keterangan) VALUES
('R-PROG', 'Lantai 1 Blok A', 'Rak kategori Programming'),
('R-DB', 'Lantai 1 Blok B', 'Rak kategori Database'),
('R-WEB', 'Lantai 2 Blok A', 'Rak kategori Web Design'),
('R-NET', 'Lantai 2 Blok B', 'Rak kategori Networking'),
('R-DS', 'Lantai 3 Blok A', 'Rak kategori Data Science');

-- =========================================================
-- 3) TABEL BUKU (SKEMA LAMA) + MODIFIKASI KE FOREIGN KEY
-- =========================================================

CREATE TABLE buku (
    id_buku INT AUTO_INCREMENT PRIMARY KEY,
    kode_buku VARCHAR(20) NOT NULL UNIQUE,
    judul VARCHAR(150) NOT NULL,
    kategori ENUM('Programming','Database','Web Design','Networking','Data Science') NOT NULL,
    pengarang VARCHAR(100) NOT NULL,
    penerbit VARCHAR(100) NOT NULL,
    tahun YEAR NOT NULL,
    harga DECIMAL(12,2) NOT NULL,
    stok INT NOT NULL DEFAULT 0,
    id_rak INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME NULL
) ENGINE=InnoDB;

INSERT INTO buku
(kode_buku, judul, kategori, pengarang, penerbit, tahun, harga, stok, id_rak)
VALUES
('BK-001', 'Pemrograman PHP untuk Pemula', 'Programming', 'Budi Raharjo', 'Informatika', 2021, 75000, 10, 1),
('BK-002', 'Mastering MySQL Database', 'Database', 'Andi Nugroho', 'Graha Ilmu', 2022, 95000, 5, 2),
('BK-003', 'Laravel Framework Advanced', 'Programming', 'Siti Aminah', 'Informatika', 2024, 125000, 8, 1),
('BK-004', 'Web Design Principles', 'Web Design', 'Dedi Santoso', 'Andi', 2020, 85000, 0, 3),
('BK-005', 'Network Security Fundamentals', 'Networking', 'Rina Wijaya', 'Erlangga', 2023, 110000, 3, 4),
('BK-006', 'PHP Web Services', 'Programming', 'Budi Raharjo', 'Informatika', 2024, 90000, 12, 1),
('BK-007', 'PostgreSQL Advanced', 'Database', 'Ahmad Yani', 'Graha Ilmu', 2025, 115000, 7, 2),
('BK-008', 'JavaScript Modern', 'Programming', 'Siti Aminah', 'Informatika', 2023, 80000, 0, 1),
('BK-009', 'Data Mining Dasar', 'Data Science', 'Rudi Hartono', 'Deepublish', 2019, 99000, 9, 5),
('BK-010', 'Machine Learning Praktis', 'Data Science', 'Nina Marlina', 'Informatika', 2024, 135000, 6, 5),
('BK-011', 'UI UX untuk Developer', 'Web Design', 'Farhan Akbar', 'Andi', 2022, 88000, 4, 3),
('BK-012', 'Cloud Computing Essentials', 'Networking', 'Lia Kurnia', 'Erlangga', 2025, 128000, 11, 4),
('BK-013', 'Algoritma dan Struktur Data', 'Programming', 'Yoga Prasetyo', 'Graha Ilmu', 2021, 92000, 13, 1),
('BK-014', 'Docker untuk Pemula', 'Networking', 'Rahmat Fauzi', 'Deepublish', 2024, 105000, 5, 4),
('BK-015', 'Statistik untuk Data Science', 'Data Science', 'Dina Pratami', 'Deepublish', 2022, 118000, 8, 5);

-- Modifikasi struktur buku: kategori -> id_kategori, penerbit -> id_penerbit
ALTER TABLE buku
    ADD COLUMN id_kategori INT NULL AFTER judul,
    ADD COLUMN id_penerbit INT NULL AFTER pengarang;

UPDATE buku b
JOIN kategori_buku k ON b.kategori = k.nama_kategori
SET b.id_kategori = k.id_kategori;

UPDATE buku b
JOIN penerbit p ON b.penerbit = p.nama_penerbit
SET b.id_penerbit = p.id_penerbit;

ALTER TABLE buku
    MODIFY id_kategori INT NOT NULL,
    MODIFY id_penerbit INT NOT NULL;

ALTER TABLE buku
    DROP COLUMN kategori,
    DROP COLUMN penerbit;

ALTER TABLE buku
    ADD CONSTRAINT fk_buku_kategori
        FOREIGN KEY (id_kategori) REFERENCES kategori_buku(id_kategori)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    ADD CONSTRAINT fk_buku_penerbit
        FOREIGN KEY (id_penerbit) REFERENCES penerbit(id_penerbit)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    ADD CONSTRAINT fk_buku_rak
        FOREIGN KEY (id_rak) REFERENCES rak(id_rak)
        ON UPDATE CASCADE ON DELETE SET NULL;

CREATE INDEX idx_buku_kategori ON buku(id_kategori);
CREATE INDEX idx_buku_penerbit ON buku(id_penerbit);
CREATE INDEX idx_buku_rak ON buku(id_rak);

-- =========================================================
-- 4) QUERY YANG WAJIB DIBUAT
-- =========================================================

-- Q1: JOIN untuk tampilkan buku dengan nama kategori dan penerbit
SELECT
    b.id_buku,
    b.kode_buku,
    b.judul,
    b.pengarang,
    k.nama_kategori,
    p.nama_penerbit,
    b.tahun,
    b.harga,
    b.stok
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit p ON b.id_penerbit = p.id_penerbit
WHERE b.deleted_at IS NULL
ORDER BY b.judul ASC;

-- Q2: Jumlah buku per kategori
SELECT
    k.id_kategori,
    k.nama_kategori,
    COUNT(b.id_buku) AS jumlah_buku,
    COALESCE(SUM(b.stok), 0) AS total_stok
FROM kategori_buku k
LEFT JOIN buku b 
    ON b.id_kategori = k.id_kategori
   AND b.deleted_at IS NULL
WHERE k.deleted_at IS NULL
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY jumlah_buku DESC, k.nama_kategori ASC;

-- Q3: Jumlah buku per penerbit
SELECT
    p.id_penerbit,
    p.nama_penerbit,
    COUNT(b.id_buku) AS jumlah_buku,
    COALESCE(SUM(b.stok), 0) AS total_stok
FROM penerbit p
LEFT JOIN buku b
    ON b.id_penerbit = p.id_penerbit
   AND b.deleted_at IS NULL
WHERE p.deleted_at IS NULL
GROUP BY p.id_penerbit, p.nama_penerbit
ORDER BY jumlah_buku DESC, p.nama_penerbit ASC;

-- Q4: Buku beserta detail lengkap (kategori + penerbit + rak)
SELECT
    b.kode_buku,
    b.judul,
    b.pengarang,
    k.nama_kategori,
    p.nama_penerbit,
    r.kode_rak,
    r.lokasi,
    b.tahun,
    b.harga,
    b.stok,
    CASE WHEN b.stok > 0 THEN 'Tersedia' ELSE 'Habis' END AS status_stok
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit p ON b.id_penerbit = p.id_penerbit
LEFT JOIN rak r ON b.id_rak = r.id_rak
WHERE b.deleted_at IS NULL
ORDER BY k.nama_kategori, b.judul;

-- =========================================================
-- 5) BONUS: STORED PROCEDURE
-- =========================================================

DELIMITER $$

CREATE PROCEDURE sp_tambah_buku (
    IN p_kode_buku VARCHAR(20),
    IN p_judul VARCHAR(150),
    IN p_pengarang VARCHAR(100),
    IN p_tahun YEAR,
    IN p_harga DECIMAL(12,2),
    IN p_stok INT,
    IN p_id_kategori INT,
    IN p_id_penerbit INT,
    IN p_id_rak INT
)
BEGIN
    INSERT INTO buku
    (kode_buku, judul, pengarang, tahun, harga, stok, id_kategori, id_penerbit, id_rak)
    VALUES
    (p_kode_buku, p_judul, p_pengarang, p_tahun, p_harga, p_stok, p_id_kategori, p_id_penerbit, p_id_rak);
END $$

CREATE PROCEDURE sp_soft_delete_buku (
    IN p_id_buku INT
)
BEGIN
    UPDATE buku
    SET deleted_at = NOW()
    WHERE id_buku = p_id_buku
      AND deleted_at IS NULL;
END $$

DELIMITER ;

-- Contoh pemanggilan prosedur:
-- CALL sp_tambah_buku('BK-016', 'Pemodelan Data Relasional', 'Agus Setiawan', 2023, 97000, 6, 2, 2, 2);
-- CALL sp_soft_delete_buku(16);
