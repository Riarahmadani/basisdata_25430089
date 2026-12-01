-- ===================================================
-- Contoh Kueri Studi Kasus Koperasi Mahasiswa (Kopma)
-- Sesuai Langkah Percobaan Modul 7 Buku Praktikum
-- ===================================================

USE kopma_123;

-- ---------------------------------------------------
-- 1. Kueri KI-03: Menampilkan barang yang stoknya di bawah batas minimum
-- Pertanyaan: Barang apa saja yang perlu segera dipesan ulang ke pemasok?
-- Hasil yang diharapkan: Daftar barang dengan selisih kekurangan stok terurut dari terbesar
-- ---------------------------------------------------
SELECT kode_barang, nama_barang, stok_barang, stok_min_barang, 
       (stok_min_barang - stok_barang) AS kurang
FROM barang 
WHERE stok_barang < stok_min_barang 
ORDER BY kurang DESC;

-- ---------------------------------------------------
-- 2. Kueri Kombinasi: Pola teks, fungsi tanggal, dan kondisi
-- Pertanyaan: Menampilkan data anggota lengkap dengan label diskon dan pemformatan tanggal
-- Hasil yang diharapkan: Nama, tanggal terdaftar terformat, nomor HP, dan keterangan diskon
-- ---------------------------------------------------
SELECT CONCAT(nama_anggota, ' (', no_anggota, ')') AS anggota,
       DATE_FORMAT(tgl_daftar_anggota, '%d-%m-%Y') AS tgl_daftar,
       IFNULL(no_hp_anggota, '-') AS hp,
       CASE status_anggota 
           WHEN 'aktif' THEN 'Diskon 5%'
           ELSE 'Tanpa diskon' 
       END AS keterangan
FROM anggota
WHERE nama_anggota LIKE '%a%'
ORDER BY tgl_daftar_anggota DESC
LIMIT 5;