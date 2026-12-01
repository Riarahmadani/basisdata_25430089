-- ============================================================
-- Berkas : p06_data_25430089.sql
-- Praktikum Basis Data - Modul 6 (DML & Data Sampel Proyek)
-- Nama   : Ria Rahmadani
-- NIM    : 25430089 (Parameter P = 9)
-- Tema   : Akademik (akad_089)
-- ============================================================

-- Pilih database target dan jalankan DDL Akademik sebelum data ini.

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE detail_krs;
TRUNCATE TABLE penilaian;
TRUNCATE TABLE krs;
TRUNCATE TABLE kelas_perkuliahan;
TRUNCATE TABLE mata_kuliah;
TRUNCATE TABLE mahasiswa;
TRUNCATE TABLE dosen;

SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------
-- 1. DATA DOSEN (5 BARIS)
-- ------------------------------------------------------------
INSERT INTO dosen
    (id_dosen, kode_dosen, nama_dosen, email_dosen, prodi_dosen)
VALUES
    (1, 'D01', 'Dedi Irawan, S.Kom., M.T.I.', 'dedi@ummetro.ac.id', 'Ilmu Komputer'),
    (2, 'D02', 'Ahmad Syafii, M.T.', 'syafii@ummetro.ac.id', 'Sistem Informasi'),
    (3, 'D03', 'Nadia Putri, M.Kom.', 'nadia@ummetro.ac.id', 'Teknik Informatika'),
    (4, 'D04', 'Budi Santoso, M.Cs.', 'budi.santoso@ummetro.ac.id', 'Sistem Informasi'),
    (5, 'D05', 'Eka Rahmawati, M.T.I.', 'eka.rahmawati@ummetro.ac.id', 'Teknik Informatika');

-- ------------------------------------------------------------
-- 2. DATA MAHASISWA (6 BARIS)
-- ------------------------------------------------------------
INSERT INTO mahasiswa
    (id_mahasiswa, nim_mahasiswa, nama_mahasiswa, prodi_mahasiswa,
     angkatan_mahasiswa, no_hp_mahasiswa, status_aktif_mahasiswa)
VALUES
    (1, '25430089', 'Ria Rahmadani', 'Ilmu Komputer', 2025, '081234567889', 'Aktif'),
    (2, '25430001', 'Budi Santoso', 'Ilmu Komputer', 2025, '081234567890', 'Aktif'),
    (3, '25430002', 'Siti Aminah', 'Ilmu Komputer', 2025, '081234567891', 'Aktif'),
    (4, '25430003', 'Eko Prasetyo', 'Sistem Informasi', 2025, '081234567892', 'Aktif'),
    (5, '25430004', 'Dewi Lestari', 'Teknik Informatika', 2024, '081234567893', 'Cuti'),
    (6, '25430005', 'Rian Hidayat', 'Ilmu Komputer', 2025, '081234567894', 'Aktif');

-- ------------------------------------------------------------
-- 3. DATA MATA KULIAH (9 BARIS)
-- ------------------------------------------------------------
INSERT INTO mata_kuliah
    (id_mk, kode_mk, nama_mk, sks, semester_kurikulum)
VALUES
    (1, 'INF301', 'Basis Data', 3, 3),
    (2, 'INF302', 'Kecerdasan Buatan', 3, 3),
    (3, 'INF303', 'Statistika dan Probabilitas', 2, 3),
    (4, 'INF304', 'Organisasi Komputer', 3, 3),
    (5, 'INF305', 'Sistem Operasi', 4, 5),
    (6, 'INF501', 'Kecerdasan Buatan Lanjut', 4, 5),
    (7, 'INF502', 'Analisis Sistem', 2, 5),
    (8, 'INF101', 'Algoritma Pemrograman', 4, 1),
    (9, 'INF102', 'Matematika Diskrit', 3, 1);

-- ------------------------------------------------------------
-- 4. DATA KELAS PERKULIAHAN (10 BARIS)
-- Dua kelas berkapasitas lebih dari 30, sesuai hasil KI-06 P07.
-- ------------------------------------------------------------
INSERT INTO kelas_perkuliahan
    (id_kelas, kode_kelas, kode_mk, kode_dosen, ruangan, kapasitas)
VALUES
    (1, 'KLS-INF301-A', 1, 1, 'Lab Komputer 1', 30),
    (2, 'KLS-INF302-A', 2, 3, 'Ruang 201', 35),
    (3, 'KLS-INF303-A', 3, 2, 'Ruang 202', 40),
    (4, 'KLS-INF304-A', 4, 1, 'Ruang 203', 30),
    (5, 'KLS-INF305-A', 5, 4, 'Ruang 204', 30),
    (6, 'KLS-INF501-A', 6, 5, 'Ruang 205', 25),
    (7, 'KLS-INF502-A', 7, 2, 'Ruang 206', 30),
    (8, 'KLS-INF101-A', 8, 3, 'Ruang 207', 30),
    (9, 'KLS-INF102-A', 9, 4, 'Ruang 208', 30),
    (10, 'KLS-INF301-B', 1, 5, 'Lab Komputer 2', 25);

-- ------------------------------------------------------------
-- 5. DATA KRS (P + 1 = 10 BARIS)
-- Tanggal sengaja berada di luar rentang KI-03 pada P07.
-- ------------------------------------------------------------
INSERT INTO krs
    (id_krs, no_krs, nim, semester_aktif, tanggal_pengajuan, status_persetujuan)
VALUES
    (1, 'KRS-20261-001', '25430089', '20261', '2026-09-01 08:30:00', 'Disetujui'),
    (2, 'KRS-20261-002', '25430001', '20261', '2026-09-01 09:15:00', 'Disetujui'),
    (3, 'KRS-20261-003', '25430002', '20261', '2026-09-02 10:00:00', 'Pending'),
    (4, 'KRS-20261-004', '25430003', '20261', '2026-09-02 11:20:00', 'Disetujui'),
    (5, 'KRS-20261-005', '25430004', '20261', '2026-09-03 08:45:00', 'Disetujui'),
    (6, 'KRS-20261-006', '25430005', '20261', '2026-09-03 09:10:00', 'Disetujui'),
    (7, 'KRS-20252-001', '25430089', '20252', '2026-02-01 08:30:00', 'Disetujui'),
    (8, 'KRS-20252-002', '25430001', '20252', '2026-02-01 09:15:00', 'Disetujui'),
    (9, 'KRS-20252-003', '25430002', '20252', '2026-02-02 10:00:00', 'Disetujui'),
    (10, 'KRS-20252-004', '25430003', '20252', '2026-02-02 11:20:00', 'Disetujui');

-- ------------------------------------------------------------
-- 6. DATA DETAIL KRS (90 BARIS = 10 KRS x 9 KELAS)
-- KI-09 tetap menampilkan dua baris untuk kelas dengan ID 1.
-- ------------------------------------------------------------
INSERT INTO detail_krs (id_krs, id_kelas)
SELECT k.id_krs, c.id_kelas
FROM krs AS k
CROSS JOIN kelas_perkuliahan AS c
WHERE (k.id_krs IN (1, 2) AND c.id_kelas BETWEEN 1 AND 9)
   OR (k.id_krs BETWEEN 3 AND 10 AND c.id_kelas BETWEEN 2 AND 10);

-- ------------------------------------------------------------
-- 7. DATA PENILAIAN (2 BARIS; 1 GRADE A UNTUK KI-07)
-- ------------------------------------------------------------
INSERT INTO penilaian
    (nim, id_kelas, nilai_tugas, nilai_uts, nilai_uas, nilai_akhir, grade)
VALUES
    ('25430089', 1, 85.00, 80.00, 90.00, 85.50, 'A'),
    ('25430001', 2, 75.00, 70.00, 80.00, 75.00, 'B');
