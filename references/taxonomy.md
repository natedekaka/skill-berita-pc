# Taksonomi Berita PC

Gunakan untuk klasifikasi otomatis. Pilih satu kategori utama; gunakan
kategori yang sudah ada sebelum membuat baru. Bila tidak pas, ambil terdekat
dan tandai `category_confidence: low`.

## Kategori utama

| Kategori | Ruang lingkup | Contoh subkategori |
|---|---|---|
| Komputer & Hardware | Laptop/PC jadi, komponen, periferal, storage, display | Laptop, Komponen PC, GPU, CPU, Storage, Monitor, Periferal |
| Sistem Operasi | Windows, Linux, macOS, ChromeOS, update & lifecycle OS | Windows, Linux, macOS, ChromeOS, Update OS |
| Aplikasi & Software | Aplikasi desktop, suite perkantoran, AI tools, driver, utilitas | Aplikasi Produktivitas, AI Tools, Driver, Utilitas, Browser |
| Game PC | Game, patch, DLC, store, esports PC, industri game | Rilis Game, Patch & DLC, Steam/Epic/GOG, Esports PC, Industri Game |
| Internet & Keamanan | Keamanan siber dasar, browser, privasi, layanan online yang terkait PC | Keamanan Siber, Privasi, Browser, Kerentanan & Patch |
| Industri Teknologi | Perusahaan, merger, kebijakan, pasar PC/game yang berdampak pengguna | Perusahaan, Kebijakan Platform, Pasar PC |
| Tips & Tutorial | How-to, troubleshooting, optimasi, perawatan | Tutorial OS, Troubleshooting, Optimasi, Tutorial Aplikasi, Tutorial Game |
| Review & Perbandingan | Uji produk/game, bandingkan varian/model | Review Laptop, Review Komponen, Review Game, Perbandingan |

Catatan pemakaian:

- Artikel tutorial yang kebetulan membahas satu aplikasi tetap
  `Tips & Tutorial` bila tujuan utamanya langkah-langkah; aplikasi menjadi
  tag/subkategori.
- Berita kerentanan keamanan masuk `Internet & Keamanan`, bukan digabung
  ke kategori OS/aplikasi yang terdampak (sebutkan di tag).
- Review game di kategori `Review & Perbandingan`; berita patch game di
  `Game PC`.

## article_type

```text
straight_news
breaking
update
explainer
tutorial
troubleshooting
review
comparison
preview
fact_check
press_release
analysis
feature
correction
```

- `press_release` hanya bila naskah secara eksplisit meliput pernyataan resmi
  sebagai sumber utama; tetap beri label atribusi vendor.
- `preview` untuk produk/game yang belum rilis; dilarang kesimpulan performa.
- `comparison` untuk naskah yang tujuan utamanya membandingkan 2+ produk/game.

## Urgensi / relevansi waktu

```text
breaking    # perkembangan hari ini; standar verifikasi tidak turun
terbaru     # baru, masih relevan dalam hitungan hari/minggu
biasa       # tidak mendesak
evergreen   # tutorial/explainer yang tahan lama; tetap butuh tanggal versi
follow_up   # lanjutan berita sebelumnya (patch, koreksi harga, dsb.)
```

## Audiens dan level

```yaml
audience: "umum"   # umum | pelajar | mahasiswa | guru | profesional | mahir
level: "awam"      # awam | menengah | mahir  (kedalaman penjelasan & glosarium)
```

- Default: `audience: umum`, `level: awam` dengan glosarium mini.
- `pelajar` dipakai bila naskah memang materi belajar (sekolah/kampus) —
  tetapi modul ajar/LKPD resmi tetap milik `skill-agent-guru-informatika-sma`.
- Jangan mengasumsikan pembaca tahu singkatan (NVMe, UEFI, TDP, API):
  definisikan saat pertama muncul pada level awam/menengah.

## Region (wilayah)

```text
Indonesia        # harga/ketersediaan Indonesia
Internasional    # rilis global, harga USD/MSRP
[wilayah lain bila sumber menyebutnya]
```

`region` klasifikasi berbeda dari wilayah harga di isi: naskah global bisa
memuat harga Indonesia sebagai satu baris bertanggal. Jangan mencampur
keduanya tanpa label.

## Sensitivitas

```text
normal
copyright            # screenshot/artwork, musik, trailer
security_risk        # kerentanan, peringatan keamanan
privacy              # data pribadi/kebocoran
money                # harga, langganan, pembelian (bukan nasihat keuangan)
account_risk         # risiko akun/ban bila salah langkah tutorial
hardware_risk        # listrik, BIOS/firmware, penggantian komponen
rumor                # bocoran yang belum resmi
ai_disclosure
```

Sensitivitas menaikkan peringatan dan pengecekan, bukan melarang topik.

## Tag

- 3–8 tag spesifik: nama produk persis, versi yang dibahas, konsep, game,
  vendor, platform (Steam/Windows 11/dll.).
- Jangan memakai tag berisi klaim belum terverifikasi (“GPU tercepat”) —
  tag adalah label topik, bukan judul promosi.
- Ejaan produk konsisten dengan ejaan resmi vendor.
- Pisahkan `keywords` SEO dari tag klasifikasi.

Contoh (placeholder format, bukan klaim):

```yaml
category: Sistem Operasi
subcategory: Windows
tags:
  - Windows 11
  - pembaruan sistem
  - versi [nomor build dari sumber]
article_type: straight_news
urgency: terbaru
region: Internasional
audience: umum
level: awam
sensitivity: []
classification_reason: Berita update OS resmi dengan changelog vendor.
category_confidence: high
```

## Kategori: confidence

```yaml
category_confidence: high    # topik jelas satu kategori
category_confidence: medium  # lintas kategori, utama masih masuk akal
category_confidence: low     # ambigu; sebutkan alternatif di alasan
```
