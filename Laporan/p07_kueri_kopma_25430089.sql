-- ==========================================================
-- Modul 7: Kueri Dasar, Filter, Agregasi, & Penggabungan (JOIN)
-- Database : kopma_089
-- NIM      : 25430089 (Ria Rahmadani), Parameter P = 9
-- ==========================================================

-- Pilih database Kopma target (misalnya kopma_089_uji) sebelum menjalankan kueri.

-- K01: Proyeksi & Pengurutan (Daftar barang urut harga tertinggi ke terendah)
SELECT kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang
FROM barang
ORDER BY harga_jual_barang DESC, nama_barang ASC;

-- K02: Filter kondisi majemuk (Barang kategori ATK atau minuman dengan stok > 20)
SELECT kode_barang, nama_barang, kategori_barang, harga_jual_barang, stok_barang
FROM barang
WHERE kategori_barang IN ('ATK', 'minuman')
  AND stok_barang > 20
ORDER BY kategori_barang ASC, harga_jual_barang ASC;

-- K03: Pencarian pola LIKE & penanganan NULL (Transaksi penjualan non-anggota / umum)
SELECT id_penjualan, no_nota_penjualan, tgl_penjualan, id_petugas, id_anggota, bayar_penjualan
FROM penjualan
WHERE no_nota_penjualan LIKE 'NT-2026-%'
  AND id_anggota IS NULL
ORDER BY tgl_penjualan ASC
LIMIT 9;

-- K04: Agregasi & Pengelompokan (Jumlah nota & total bayar per tanggal transaksi)
SELECT
    DATE(tgl_penjualan) AS tanggal_transaksi,
    COUNT(id_penjualan) AS jumlah_nota,
    SUM(bayar_penjualan) AS total_pembayaran,
    AVG(bayar_penjualan) AS rata_rata_bayar
FROM penjualan
GROUP BY DATE(tgl_penjualan)
ORDER BY tanggal_transaksi ASC;

-- K05: Agregasi dengan HAVING (Barang dengan total terjual >= 30 unit)
SELECT
    b.kode_barang,
    b.nama_barang,
    b.kategori_barang,
    SUM(dp.qty_detail_penjualan) AS total_unit_terjual,
    SUM(dp.qty_detail_penjualan * dp.harga_satuan_detail_penjualan) AS total_omzet
FROM detail_penjualan dp
JOIN barang b ON dp.id_barang = b.id_barang
GROUP BY b.id_barang, b.kode_barang, b.nama_barang, b.kategori_barang
HAVING SUM(dp.qty_detail_penjualan) >= 30
ORDER BY total_omzet DESC;

-- K06: INNER JOIN & LEFT JOIN (Rincian nota penjualan beserta kasir dan nama anggota/umum)
SELECT
    p.no_nota_penjualan,
    p.tgl_penjualan,
    pt.nama_petugas AS kasir,
    COALESCE(a.nama_anggota, 'Pembeli Umum') AS pembeli,
    b.nama_barang,
    dp.qty_detail_penjualan AS qty,
    dp.harga_satuan_detail_penjualan AS harga_satuan,
    (dp.qty_detail_penjualan * dp.harga_satuan_detail_penjualan) AS subtotal
FROM penjualan p
INNER JOIN petugas pt ON p.id_petugas = pt.id_petugas
LEFT JOIN anggota a ON p.id_anggota = a.id_anggota
INNER JOIN detail_penjualan dp ON p.id_penjualan = dp.id_penjualan
INNER JOIN barang b ON dp.id_barang = b.id_barang
ORDER BY p.tgl_penjualan ASC, p.no_nota_penjualan ASC
LIMIT 15;

-- K07: JOIN Laporan Pembelian dari Pemasok
SELECT
    pb.no_faktur_pembelian,
    pb.tgl_pembelian,
    pm.nama_pemasok,
    pb.status_pembelian,
    b.nama_barang,
    dpb.qty_detail_pembelian,
    dpb.harga_beli_detail_pembelian,
    (dpb.qty_detail_pembelian * dpb.harga_beli_detail_pembelian) AS total_beli
FROM pembelian pb
INNER JOIN pemasok pm ON pb.id_pemasok = pm.id_pemasok
INNER JOIN detail_pembelian dpb ON pb.id_pembelian = dpb.id_pembelian
INNER JOIN barang b ON dpb.id_barang = b.id_barang
ORDER BY pb.tgl_pembelian ASC;