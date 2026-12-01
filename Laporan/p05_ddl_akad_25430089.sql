-- ============================================================================
-- DDL Akademik untuk instalasi database yang sudah dipilih.
-- Database target dipilih oleh install_uts_25430089.sql.
-- ============================================================================

CREATE TABLE dosen (
    id_dosen INT AUTO_INCREMENT PRIMARY KEY,
    kode_dosen VARCHAR(10) NOT NULL UNIQUE,
    nama_dosen VARCHAR(100) NOT NULL,
    email_dosen VARCHAR(150) NOT NULL UNIQUE,
    prodi_dosen VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE mahasiswa (
    id_mahasiswa INT AUTO_INCREMENT PRIMARY KEY,
    nim_mahasiswa CHAR(8) NOT NULL,
    nama_mahasiswa VARCHAR(100) NOT NULL,
    prodi_mahasiswa VARCHAR(100) NOT NULL,
    angkatan_mahasiswa YEAR NOT NULL,
    no_hp_mahasiswa VARCHAR(20),
    status_aktif_mahasiswa ENUM('Aktif', 'Cuti', 'Lulus', 'Keluar')
        NOT NULL DEFAULT 'Aktif',
    CONSTRAINT uq_mahasiswa_nim UNIQUE (nim_mahasiswa)
) ENGINE=InnoDB;

CREATE TABLE mata_kuliah (
    id_mk INT AUTO_INCREMENT PRIMARY KEY,
    kode_mk VARCHAR(20) NOT NULL UNIQUE,
    nama_mk VARCHAR(120) NOT NULL,
    sks TINYINT UNSIGNED NOT NULL CHECK (sks > 0),
    semester_kurikulum TINYINT UNSIGNED NOT NULL
        CHECK (semester_kurikulum BETWEEN 1 AND 8)
) ENGINE=InnoDB;

CREATE TABLE kelas_perkuliahan (
    id_kelas INT AUTO_INCREMENT PRIMARY KEY,
    kode_kelas VARCHAR(30) NOT NULL UNIQUE,
    kode_mk INT NOT NULL,
    kode_dosen INT NOT NULL,
    ruangan VARCHAR(60) NOT NULL,
    kapasitas SMALLINT NOT NULL CHECK (kapasitas >= 0),
    FOREIGN KEY (kode_mk) REFERENCES mata_kuliah(id_mk)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (kode_dosen) REFERENCES dosen(id_dosen)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE krs (
    id_krs INT AUTO_INCREMENT PRIMARY KEY,
    no_krs VARCHAR(25) NOT NULL UNIQUE,
    nim CHAR(8) NOT NULL,
    semester_aktif CHAR(5) NOT NULL,
    tanggal_pengajuan DATETIME NOT NULL,
    status_persetujuan ENUM('Pending', 'Disetujui', 'Ditolak')
        NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (nim) REFERENCES mahasiswa(nim_mahasiswa)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE detail_krs (
    id_krs INT NOT NULL,
    id_kelas INT NOT NULL,
    PRIMARY KEY (id_krs, id_kelas),
    FOREIGN KEY (id_krs) REFERENCES krs(id_krs)
        ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (id_kelas) REFERENCES kelas_perkuliahan(id_kelas)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE penilaian (
    id_nilai INT AUTO_INCREMENT PRIMARY KEY,
    nim CHAR(8) NOT NULL,
    id_kelas INT NOT NULL,
    nilai_tugas DECIMAL(5,2) NOT NULL
        CHECK (nilai_tugas BETWEEN 0 AND 100),
    nilai_uts DECIMAL(5,2) NOT NULL
        CHECK (nilai_uts BETWEEN 0 AND 100),
    nilai_uas DECIMAL(5,2) NOT NULL
        CHECK (nilai_uas BETWEEN 0 AND 100),
    nilai_akhir DECIMAL(5,2) NOT NULL
        CHECK (nilai_akhir BETWEEN 0 AND 100),
    grade ENUM('A', 'AB', 'B', 'BC', 'C', 'D', 'E') NOT NULL,
    UNIQUE (nim, id_kelas),
    FOREIGN KEY (nim) REFERENCES mahasiswa(nim_mahasiswa)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    FOREIGN KEY (id_kelas) REFERENCES kelas_perkuliahan(id_kelas)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
