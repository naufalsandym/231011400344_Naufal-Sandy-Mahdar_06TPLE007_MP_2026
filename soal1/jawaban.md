# 📱 UTS Mobile Programming

## Desain & Implementasi Aplikasi Workshop Kampus

---

## 🧾 SOAL 1 — DESAIN HALAMAN UTAMA

### 1. Sketsa Layout

Desain halaman utama aplikasi disusun secara vertikal menggunakan struktur `Column`.
Layout terdiri dari dua bagian utama:

* **Header (Bagian Atas)**

  * Menampilkan judul aplikasi: *Workshop Kampus*

* **Daftar Workshop (Scrollable)**

  * Menggunakan `ListView.builder`
  * Setiap item berupa kartu (card) berisi:

    * Judul workshop
    * Tanggal
    * Lokasi
    * Kuota peserta
    * Tombol **Daftar**

**Struktur Layout:**

```
Header
↓
List Workshop (scroll)
   ↓
   Card Workshop
      - Judul
      - Tanggal
      - Lokasi
      - Kuota
      - Tombol Daftar
```

---

### 2. Alasan Pemilihan Widget

Berikut widget yang digunakan beserta alasannya:

* **Column**
  Digunakan untuk menyusun komponen secara vertikal (header dan list).

* **ListView.builder**
  Digunakan untuk menampilkan data dalam jumlah banyak secara efisien dan dinamis.

* **Container**
  Digunakan sebagai pembungkus kartu (card) agar bisa diberi dekorasi seperti warna, shadow, dan border radius.

* **Row**
  Digunakan untuk menyusun ikon dan teks dalam satu baris.

* **Text**
  Untuk menampilkan informasi workshop seperti judul, tanggal, lokasi, dan kuota.

* **InkWell**
  Digunakan untuk membuat tombol interaktif (klik pada tombol daftar).

---