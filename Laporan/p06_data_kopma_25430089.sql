-- ==========================================================
-- Modul 6: Manipulasi Data (DML) & Pengujian Batasan
-- Database : kopma_089
-- NIM      : 25430089 (Ria Rahmadani)
-- ==========================================================

-- Pilih database target dan jalankan DDL Kopma sebelum data ini.

-- 1. Pengisian Data Master (Petugas, Barang, Anggota, Pemasok)
INSERT INTO petugas (kode_petugas, nama_petugas, peran_petugas) VALUES
('K01', 'Dimas', 'kasir'),
('K02', 'Sari', 'kasir'),
('K03', 'Rina', 'kasir'),
('G01', 'Joko', 'gudang'),
('P01', 'Ketua Kopma', 'ketua');

INSERT INTO barang (kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang, stok_min_barang) VALUES
('ATK-001', 'Pulpen Gel 0.5', 'ATK', 4000, 500, 20),
('ATK-002', 'Buku Tulis 58', 'ATK', 6500, 500, 20),
('MNM-001', 'Air Mineral 600', 'minuman', 4000, 500, 24),
('MKN-001', 'Roti Cokelat', 'makanan', 5000, 500, 10);

INSERT INTO anggota (no_anggota, nim_anggota, nama_anggota, prodi_anggota, no_hp_anggota, status_anggota, tgl_daftar_anggota) VALUES
('AGT-001', '25430001', 'Nadia Putri', 'Sistem Informasi', '081234567001', 'aktif', '2025-09-01'),
('AGT-002', '25430002', 'Bima Pratama', 'Informatika', '081234567002', 'aktif', '2025-09-02'),
('AGT-003', '25430003', 'Ayu Lestari', 'Sistem Informasi', '081234567003', 'nonaktif', '2025-09-05'),
('AGT-004', '25430004', 'Rizky Maulana', 'Teknik Komputer', '081234567004', 'aktif', '2025-09-10');

INSERT INTO pemasok (nama_pemasok, telepon_pemasok, alamat_pemasok) VALUES
('CV Sumber Alat', '08210000111', 'Jl. Pendidikan No. 12'),
('PT Tirta Segar', '08210000222', 'Jl. Raya Kampus No. 45'),
('UD Roti Manis', '08210000333', 'Jl. Melati No. 8');

-- 2. Pengisian Data Transaksi Pembelian & Detail Pembelian
INSERT INTO pembelian (no_faktur_pembelian, tgl_pembelian, id_pemasok, status_pembelian) VALUES
('FBL-001', '2026-10-01', 1, 'diterima'),
('FBL-002', '2026-10-05', 2, 'diterima'),
('FBL-003', '2026-10-10', 3, 'dipesan');

INSERT INTO detail_pembelian (id_pembelian, id_barang, qty_detail_pembelian, harga_beli_detail_pembelian) VALUES
(1, 1, 100, 2800),
(1, 2, 80, 4500),
(2, 3, 120, 2500),
(3, 4, 50, 3500);

-- 3. Pengisian Data Transaksi Penjualan (30 Nota & 90 Detail di 3 Tanggal Berbeda)
DROP TEMPORARY TABLE IF EXISTS tmp_seq;
CREATE TEMPORARY TABLE tmp_seq (n INT PRIMARY KEY);
INSERT INTO tmp_seq VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25),(26),(27),(28),(29),(30);

INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
SELECT
    CONCAT('NT-2026-', LPAD(n, 3, '0')),
    CASE MOD(n, 3)
        WHEN 0 THEN '2026-10-12 10:00:00'
        WHEN 1 THEN '2026-10-13 11:30:00'
        ELSE '2026-10-14 14:15:00'
    END,
    CASE MOD(n, 3) WHEN 0 THEN 1 WHEN 1 THEN 2 ELSE 3 END,
    CASE WHEN MOD(n, 4) = 0 THEN NULL ELSE MOD(n, 4) + 1 END,
    20000
FROM tmp_seq;

INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
SELECT p.id_penjualan, 1, 1, 4000 FROM penjualan p
UNION ALL
SELECT p.id_penjualan, 2, 1, 6500 FROM penjualan p
UNION ALL
SELECT p.id_penjualan, 3, 1, 4000 FROM penjualan p;

DROP TEMPORARY TABLE tmp_seq;

-- 4. Skenario Pengujian Positif & Negatif (UJ-01 s.d. UJ-08)
-- UJ-01 (Positif): Insert anggota baru valid
INSERT INTO anggota (no_anggota, nim_anggota, nama_anggota, prodi_anggota, no_hp_anggota, status_anggota, tgl_daftar_anggota)
VALUES ('AGT-005', '25430089', 'Ria Rahmadani', 'Sistem Informasi', '081234567089', 'aktif', '2026-10-15');

-- UJ-02 (Negatif - UNIQUE): Duplikat nim_anggota -> Error #1062
-- INSERT INTO anggota (no_anggota, nim_anggota, nama_anggota, prodi_anggota, no_hp_anggota, status_anggota, tgl_daftar_anggota)
-- VALUES ('AGT-006', '25430089', 'Duplikat NIM', 'Informatika', '081234567090', 'aktif', '2026-10-15');

-- UJ-03 (Negatif - CHECK): Harga jual negatif -> Error #4025
-- INSERT INTO barang (kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang, stok_min_barang)
-- VALUES ('ATK-999', 'Barang Minus', 'ATK', -1000, 10, 5);

-- UJ-04 (Negatif - FOREIGN KEY): id_petugas tidak terdaftar -> Error #1452
-- INSERT INTO penjualan (no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan)
-- VALUES ('NT-ERR-01', '2026-10-15 09:00:00', 99, 1, 10000);

-- UJ-05 (Negatif - FOREIGN KEY RESTRICT): Hapus petugas yang direferensikan -> Error #1451
-- DELETE FROM petugas WHERE id_petugas = 1;

-- UJ-06 (Negatif - Mode Aman): UPDATE tanpa WHERE kolom kunci -> Error #1175
-- SET SESSION sql_safe_updates = 1;
-- UPDATE barang SET stok_min_barang = 10;
-- SET SESSION sql_safe_updates = 0;

-- UJ-07 (Positif): UPDATE dan DELETE ber-WHERE kolom kunci
UPDATE barang SET harga_jual_barang = 4500 WHERE kode_barang = 'ATK-001';
INSERT INTO pemasok (nama_pemasok, telepon_pemasok, alamat_pemasok) VALUES ('Pemasok Uji Hapus', '08999', 'Jl. Uji');
DELETE FROM pemasok WHERE nama_pemasok = 'Pemasok Uji Hapus';

-- UJ-08 (Negatif / Gagal - Utang Desain Modul 14): Input qty melebihi stok barang
-- INSERT INTO detail_penjualan (id_penjualan, id_barang, qty_detail_penjualan, harga_satuan_detail_penjualan)
-- VALUES (1, 1, 9999, 4500);

-- 5. Query Verifikasi Jumlah Baris & Distribusi Tanggal Transaksi
SELECT 'pemasok' AS tabel_nama, COUNT(*) AS jml FROM pemasok
UNION ALL SELECT 'anggota', COUNT(*) FROM anggota
UNION ALL SELECT 'petugas', COUNT(*) FROM petugas
UNION ALL SELECT 'barang', COUNT(*) FROM barang
UNION ALL SELECT 'pembelian', COUNT(*) FROM pembelian
UNION ALL SELECT 'detail_pembelian', COUNT(*) FROM detail_pembelian
UNION ALL SELECT 'penjualan', COUNT(*) FROM penjualan
UNION ALL SELECT 'detail_penjualan', COUNT(*) FROM detail_penjualan;

SELECT DATE(tgl_penjualan) AS tgl, COUNT(*) AS jml_nota
FROM penjualan
GROUP BY DATE(tgl_penjualan)
ORDER BY tgl;