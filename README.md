# Praktikum Basis Data

## Identitas Mahasiswa

Nama: Ria Rahmadani  
NIM: 25430089  
Kelas: D  

## Identitas Proyek

**Tema:** Akademik

**Nama Organisasi:** Academic Center RR

**Lingkup Layanan:**  
Academic Center RR merupakan organisasi fiktif yang bergerak dalam pengelolaan layanan akademik mahasiswa. Sistem ini digunakan untuk mengelola data mahasiswa, mata kuliah, jadwal perkuliahan, KRS, serta nilai akademik.

## UTS Modul 8: Clean Install

Installer UTS membuat ulang hanya database uji `akad_089_uji` dan `kopma_089_uji`; database utama tidak dihapus. Jalankan klien MariaDB dari folder repository, lalu jalankan:

```sql
SOURCE install_uts_25430089.sql;
```

Skrip installer memanggil DDL dan data Akademik serta Kopma secara berurutan. Skrip DDL dan data tidak memilih database sendiri; installer memilih database target sebelum memanggil setiap berkas.

Untuk mendemokan kueri Akademik pada database uji, pilih target terlebih dahulu:

```sql
USE akad_089_uji;
SOURCE Laporan/p07_kueri_25430089.sql;
```

Untuk mendemokan kueri Kopma pada database uji, pilih target terlebih dahulu:

```sql
USE kopma_089_uji;
SOURCE Laporan/p07_kueri_kopma_25430089.sql;
```