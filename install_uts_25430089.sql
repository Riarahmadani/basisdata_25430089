-- UTS Modul 8: clean-install test for both project schemas.
-- Run the mysql client from the repository root, then:
-- SOURCE install_uts_25430089.sql;
-- WARNING: only the two *_uji databases below are dropped and rebuilt.

DROP DATABASE IF EXISTS akad_089_uji;
CREATE DATABASE akad_089_uji
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE akad_089_uji;
SOURCE Laporan/p05_ddl_akad_25430089.sql;
SOURCE Laporan/p06_data_25430089.sql;

SELECT 'mahasiswa' AS tabel, COUNT(*) AS jumlah_baris FROM mahasiswa
UNION ALL SELECT 'dosen', COUNT(*) FROM dosen
UNION ALL SELECT 'mata_kuliah', COUNT(*) FROM mata_kuliah
UNION ALL SELECT 'kelas_perkuliahan', COUNT(*) FROM kelas_perkuliahan
UNION ALL SELECT 'krs', COUNT(*) FROM krs
UNION ALL SELECT 'detail_krs', COUNT(*) FROM detail_krs
UNION ALL SELECT 'penilaian', COUNT(*) FROM penilaian;

DROP DATABASE IF EXISTS kopma_089_uji;
CREATE DATABASE kopma_089_uji
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE kopma_089_uji;
SOURCE Laporan/p05_ddl_kopma_25430089.sql;
SOURCE Laporan/p06_data_kopma_25430089.sql;
