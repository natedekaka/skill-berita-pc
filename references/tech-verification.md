# Verifikasi Teknis Berita PC

Panduan pemeriksaan khusus topik komputer, OS, aplikasi, dan game PC.
Baca bersama workflow utama di `SKILL.md`.

## Hierarki sumber

### Tingkat 1 — Primer resmi (bukti terkuat untuk klaimnya sendiri)

- Halaman produk, spec sheet, dan manual vendor (Dell, HP, Lenovo, ASUS,
  Acer, MSI, Apple, Microsoft, Google, NVIDIA, AMD, Intel, Samsung, dsb.)
- Dokumentasi/support resmi: Microsoft Learn/Support, Apple Support,
  dokumentasi distro Linux (Ubuntu, Fedora, Arch Wiki sebagai rujukan
  komunitas terkurasi), dokumentasi developer aplikasi.
- *Changelog / release notes / security advisory* resmi aplikasi, OS, driver,
  dan game — sumber utama untuk “apa yang berubah di versi ini”.
- Store page resmi developer/publisher: Steam, Epic Games Store, GOG,
  Microsoft Store — sumber utama *system requirements*, tanggal rilis,
  platform, dan fitur yang diklaim pengembang.
- Driver release notes vendor GPU/chipset (versi driver + tanggal).

Catatan: klaim vendor (“50% lebih cepat”, “AI-ready”) adalah
`attributed_claim` sampai ada pengujian independen. Tulis atribusi
“menurut vendor” di naskah.

### Tingkat 2 — Independen kuat

- Media teknologi bereputasi yang menyatakan metodologi, konfigurasi uji,
  dan versi software (mis. pengujian dengan tabel rig yang jelas).
- Badan sertifikasi/standar dan basis data resmi (NVD untuk CVE).
- Benchmark yang dapat direproduksi: nama tool, versi, skenario, hasil mentah.

### Tingkat 3 — Sekunder

Agregator dan artikel berita yang mengutip Tingkat 1–2. Telusuri ke sumber
asalnya; bila tidak ketemu, perlakukan klaimnya sebagai `attributed_claim`
dengan nama media asalnya, bukan fakta bebas.

### Tingkat 4 — Petunjuk awal saja (tidak pernah bukti final)

Forum, Reddit, Discord, YouTube, TikTok/X, “leaker”, dan tangkapan layar
tanpa sumber. Gunanya hanya untuk memutuskan apa yang perlu dicek ke
Tingkat 1–2. Rumor dari tingkat ini tidak boleh menjadi berita tanpa label
dan tanpa upaya verifikasi primer.

## Claim ledger teknis

Untuk tiap klaim kritis catat:

```yaml
- claim: ""
  claim_type: "spec|version|price|release_date|compatibility|benchmark|feature|security|quote"
  importance: "critical|important|supporting"
  verification_status: "verified|attributed_claim|unverified|not_checked|contradicted|conflict|inference|opinion|corrected"
  source_ids: []
  evidence: ""            # kutipan/parafrase bukti, bukan kesan
  confidence: "high|medium|low"
  checks:
    product_variant: ""   # nama persis, generasi, SKU/wilayah
    version_build: ""     # OS/app/game/driver patch
    region_currency: ""   # untuk harga
    as_of: ""             # tanggal bukti/harga berlaku
    test_context: ""      # hardware, resolusi, setelan, versi (benchmark)
  caveat: ""
  correction: ""
```

Aturan status:

- `verified` hanya bila sumber eksplisit mendukung **dan** konteksnya cocok
  (varian, versi, wilayah, tanggal, konfigurasi uji tidak bertentangan).
- Klaim dari vendor sendiri: `attributed_claim` (benar sebagai pernyataan
  vendor; belum tentu sebagai fakta independen).
- Dua sumber kuat bertentangan: `conflict`, tampilkan keduanya, jangan
  dirata-rata diam-diam.
- Klaim lama yang salah lalu diperbaiki: `corrected`, dan versi lama dihapus
  dari judul, lead, isi, tabel, SEO, dan ledger.

## Pemeriksaan per domain

### Hardware & laptop

- Bedakan GPU laptop vs desktop dengan nama mirip — tulis variannya.
- Bedakan seri/generasi CPU, akhiran seri (mis. hemat daya vs performa)
  hanya dari spec sheet resmi; jangan menyimpulkan kelas performa dari nama.
- Layar: ukuran, resolusi, panel, refresh rate, kecerahan (nits) — masing-
  masing dari sumbernya; jangan melengkapi yang kosong dengan tebakan.
- Baterai: Wh resmi vs klaim jam pakai vendor (klaim = attributed, syarat uji
  sering tidak sebanding antarbrand).
- Storage/memory: antarmuka (SATA/NVMe gen), slot kosong vs terisi, soldered
  vs dapat diganti — hanya bila spec sheet/manual menyatakannya.
- Model wilayah: suffix/paket regional bisa beda garansi dan isi kotak.

### Sistem operasi

- Selalu: nama + versi/build + edisi bila relevan (Home/Pro, LTS vs rolling),
  arsitektur x64/ARM64.
- Tanggal rilis ≠ tanggal ketersediaan umum ≠ tanggal akhir dukungan;
  pisahkan bila naskah menyentuh lifecycle.
- Fitur yang “baru” harus dirujuk ke changelog/release notes resmi versi itu;
  jangan menggeneralisasi ke versi lain.
- Syarat upgrade resmi berbeda dari “masih bisa dipasang” — jangan sarankan
  melewati syarat resmi tanpa label risiko dan status dukungan.

### Aplikasi & software

- Catat versi yang dibahas dan platform yang didukung (OS + versi minimum).
- Model lisensi: gratis penuh, freemium (fitur gratis), trial, subscription,
  perpetual — dari pricing page resmi; harga bertanggal dan berwilayah.
- Fitur AI/aplikasi: pisahkan “tersedia”, “beta/pratinjau”, dan “diumumkan”
  — tiga status berbeda.
- Kebijakan privasi/akun: hanya klaim yang tertulis di sumber resmi; jangan
  menyimpulkan “aman/tidak aman” tanpa bukti.

### Game PC

- Developer vs publisher dibedakan; studio yang mengumumkan bukan selalu
  yang mengembangkan.
- Tanggal: announce, wishlist, early access, rilis penuh, keluar dari early
  access, dan patch besar adalah peristiwa berbeda.
- *System requirements*: minimum tercantum untuk target tertentu (mis.
  1080p low) — kutip targetnya bila store menyatakannya. Jangan menulis
  “ringan/berat” dari minimum saja.
- Fitur platform: achievements, cloud save, cross-play, cross-progression,
  dukungan controller, dan mod resmi (Workshop) diverifikasi per platform;
  kehadiran di satu store/generasi tidak otomatis berlaku di lain.
- DRM/anti-cheat: tulis sebagai pernyataan publisher di store page; jangan
  membahas cara melewatinya.
- Patch/dlc: nomor versi dan tanggal patch; catatan “bug diperbaiki” hanya
  dari changelog resmi, bukan kesan pemain.
- Harga: edition (Standard/Deluxe/dll.) dipisahkan; diskon/region pricing
  bertanggal.

### Harga & ketersediaan

- Selalu `as_of` + wilayah + mata uang. MSRP ≠ harga pasar ≠ harga promo.
- “Mulai dari” harus menyebut varian termurahnya secara eksplisit.
- Ketersediaan terbatas/preorder/early access bukan rilis umum.
- Jangan menerjemahkan harga USD ke IDR dengan kalkulasi sendiri lalu
  menyajikannya sebagai harga resmi Indonesia.

### Benchmark & performa

Minimum konteks yang harus menyertai angka apa pun:

```text
hardware uji | resolusi & setelan | API/upscaling/frame-gen |
versi game/app & driver | rata-rata dan/atau 1% low | siapa penguji & tanggal
```

- FPS rata-rata tanpa 1% low bisa menyembunyikan patah-patah; sebutkan bila
  sumber hanya memberi rata-rata.
- Skor sintetik tidak sama dengan pengalaman nyata; jangan mengubahnya
  menjadi janji FPS game.
- Frame generation/upscaling mengubah arti angka FPS — wajib disebutkan.
- Hasil uji satu laptop/GPU tidak digeneralisasi ke semua varian bernama sama.

### Driver & update

- Sebut nomor versi driver dan tanggal rilis notes-nya.
- “Optimal untuk game X” adalah klaim vendor; tulis atribusi.
- Masalah yang “sudah diperbaiki” dirujuk ke release notes versi perbaikan.

### Keamanan siber dasar

- CVE: ID, skor severity dari NVD/vendor, versi terdampak, status patch —
  semua dari advisory resmi.
- Jangan menganjurkan mengeksploitasi celah; fokus pada patch, mitigasi
  resmi, dan tanda kompromi menurut sumber.
- Berita insiden: bedakan klaim penyerang, pernyataan korban, dan temuan
  investigator; jangan menyebut data bocor sebesar klaim tanpa verifikasi.

### Tutorial & troubleshooting

Urutan periksa sebelum terbit:

1. Versi target jelas (OS build, edisi, versi aplikasi/game) dan masuk akal
   untuk menu/langkah yang ditulis.
2. Prasyarat: hak admin, ruang disk, koneksi, akun, restart yang diperlukan.
3. Risiko: data hilang, garansi, secure boot/BIOS, rollback — peringatkan
   sebelum langkah, bukan di catatan kaki.
4. Perintah terminal/registry/konfigurasi: jelaskan efek tiap perintah dan
   cara mengembalikan (undo/rollback) bila ada.
5. Hasil akhir bisa diperiksa pembaca (status, pesan, berkas) — bukan sekadar
   “selesai”.
6. Jangan mengarang nama menu, tombol, atau screenshot. Bila langkah bergantung
   pada tampilan, tulis `[SCREENSHOT: lokasi menu pada versi X]` + alt text
   saran, dan tandai needs_verification.

## Koreksi

Bila spek, harga, tanggal, atau versi keliru setelah terbit/draft:

1. Ganti klaim di semua tempat (judul, lead, isi, tabel, SEO, ledger).
2. Isi `correction` + `updated_at` + sumber koreksi.
3. Jangan membiarkan angka lama tertinggal di ringkasan atau caption.
4. Bila harga berubah karena waktu (bukan kesalahan), tulis sebagai update
   `as_of` baru, bukan koreksi.
