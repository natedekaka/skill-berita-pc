# Template Output Berita PC

Default: Markdown netral. Format lain hanya bila diminta pengguna.
Jangan mengarang field schema platform; kosongkan/tandai yang tidak diketahui.

## Frontmatter Markdown

```yaml
---
title: ""
seo_title: ""
seo_description: ""
slug: ""
category: ""
subcategory: ""
tags: []
keywords: []
article_type: ""          # straight_news|breaking|update|explainer|tutorial|troubleshooting|review|comparison|preview|fact_check|press_release|analysis|feature|correction
audience: "umum"
level: "awam"
language: "id"
region: ""
sensitivity: []
classification_reason: ""
category_confidence: "high|medium|low"
status: "draft"           # draft|needs_verification|published
verification_status: "draft"
as_of: ""                 # tanggal bukti/harga terakhir dicek (ISO bila tahu)
published_at: ""
updated_at: ""
sources: []               # [{title, publisher, url, published_at, accessed_at, type}]
images: []                # hanya file .md: [{src, local_file, alt, caption, credit, source_url, accessed_at, rights_note}] — local_file terisi untuk paket Blogger
needs_verification: []
conflicts: []
corrections: []
notes_for_editor: ""
---
```

Aturan:

- `status` selalu mulai dari `draft`/`needs_verification`.
- Tanggal hanya diisi bila diketahui dari sumber/konteks; jangan mengarang.
- `sources[].type`: `primary|official_vendor|official_store|independent|secondary|press_release`.
- URL hanya dari sumber yang benar-benar dibuka/diberikan pengguna.
- `images[]` hanya untuk berkas `.md`: isi dari gambar resmi yang benar-benar
  dibuka dan terverifikasi dapat dimuat (lihat bagian gambar resmi di bawah).
  Untuk paket Blogger, isi juga `local_file` berupa path kemasan
  `images/<slug>/<file>` pada berkas yang benar-benar ada di disk.

## Struktur per jenis konten

### Berita (`straight_news` / `breaking` / `update`)

```markdown
# Judul akurat: produk + peristiwa + versi bila relevan

Lead: apa yang terjadi, pada produk/versi apa, kapan, dan statusnya
(resmi/dilaporkan). Satu-dua kalimat inti.

## Konteks singkat
Mengapa ini penting sekarang; posisi produk/versi dalam lini vendor.

## Detail terverifikasi
- Spek/fitur persis dari spec sheet/changelog (tabel bila perlu).
- Harga: [mata uang] per [tanggal] di [wilayah]; MSRP vs pasar dibedakan.
- Ketersediaan: announce/preorder/rilis dibedakan.

## Dampak bagi pengguna
Siapa terdampak (versi OS/aplikasi/game apa), apa yang berubah untuk mereka,
apa yang tidak berubah.

## Hal yang belum diketahui
[PERLU VERIFIKASI] bila ada; jangan menutupinya dengan kalimat meyakinkan.

## Sumber
1. Judul — Penerbit, URL. Tanggal terbit & tanggal akses bila diketahui.
```

### Explainer / materi pengetahuan

```markdown
# Judul: konsep dalam satu kalimat manfaat

Ringkasan satu pesan utama (untuk siapa, level apa).

## Definisi sederhana
Istilah + definisi satu-dua kalimat; definisi resmi bila ada.

## Analogi singkat
Satu analogi yang tidak menyesatkan; sebutkan batas analoginya bila perlu.

## Cara kerjanya / Contoh konkret
Bertumpu pada contoh nyata yang benar, bukan skenario karangan yang
disajikan sebagai fakta.

## Miskonsepsi umum
Butir yang sering tertukar (mis. MB/s vs Mbps) dengan koreksinya.

## Glosarium mini
| Istilah | Arti singkat |

## Ringkasan
3–5 poin. ## Sumber
```

### Tutorial / troubleshooting

```markdown
# Judul: hasil yang didapat + versi target

Tujuan, OS + versi/build, edisi, arsitektur, versi aplikasi/game,
perkiraan waktu, tingkat kesulitan.

## Sebelum mulai
- Prasyarat (akun/admin/ruang/koneksi).
- Risiko: kelola (backup data apa, restart, garansi) — sebelum langkah 1.
- Cara kembali (rollback) singkat.

## Langkah-langkah
1. Nama menu/lokasi persis pada versi target. [SCREENSHOT: ...] bila perlu.
2. ...

Untuk tiap langkah keputusan, sebutkan apa yang dilihat bila berhasil.

## Memeriksa hasil
Cara pembaca memastikan langkah berhasil.

## Bila gagal (troubleshooting)
Gejala umum dari sumber resmi + langkah aman berikutnya.

## Rollback
Cara mengembalikan bila ingin batal (bila relevan).

## Sumber
Dokumentasi resmi versi target.
```

### Review / perbandingan

```markdown
# Judul: produk/game + untuk siapa (tanpa superlatif kosong)

Putusan singkat netral: kelebihan utama, kekurangan utama, cocok untuk siapa.
Bukan skor tunggal tanpa metodologi.

## Metodologi & sumber uji
Hardware/software penguji, versi, tanggal, siapa penguji; sample dari vendor
hanya bila sumber menyatakannya.

## Spek resmi (tabel)
Hanya yang tertulis di spec sheet/store page; sel yang kosong ditulis
“tidak tercantum di sumber resmi”, bukan ditebak.

## Kelebihan
- Berdasarkan bukti uji/spek tertentu (sebut konteksnya).

## Kekurangan & batasan
- Termasuk hal yang tidak ditemukan di sumber resmi.

## Perbandingan
Perbedaan berarti antarvarian/model; samakan unit & definisi sebelum banding.

## Kesimpulan netral
Cocok/tidak cocok untuk tipe pengguna tertentu; tanpa afiliasi/endorse.
Harga bila disebut: tanggal + wilayah.
```

### Fact-check rumor

```markdown
# Judul: [Status] Klaim tentang produk/game

## Klaim yang diperiksa
Siapa menyebarkan, kapan, di mana; kutip/parafrasekan dengan atribusi.

## Bukti primer
Pernyataan resmi / spec sheet / changelog yang relevan (ada atau tidak ada).

## Bukti pendukung & penyangkal
Masing-masing dengan sumber & tanggal.

## Kesimpulan
Sesuai bukti: terkonfirmasi / belum terbukti / keliru / menyesatkan.
Jangan melompat ke “palsu” hanya karena belum ditemukan sumber.

## Yang masih perlu dikonfirmasi
Tanggal cek: [as_of]. Koreksi bila ada informasi resmi baru.
```

## Tabel spek/perbandingan

- Kepala tabel menyebut varian & sumber spek.
- Baris hanya atribut yang benar-benar tercantum; nilai kosong = `—` dengan
  catatan kaki “tidak tercantum di sumber resmi”.
- Satuan ditulis di nama kolom atau tiap sel, konsisten (GB, Mbps, Wh, Hz).
- Jangan membulatkan diam-diam; ikuti angka sumber.

## Gambar/foto resmi dalam file `.md`

Berlaku untuk artikel yang disimpan sebagai berkas `.md`. Format
WhatsApp/plain/JSON/copy-paste dikecualikan kecuali diminta.

Aturan penempatan:

- Satu gambar hero setelah paragraf lead pertama untuk artikel fitur,
  explainer, berita produk, dan review.
- Gambar tambahan hanya pada bagian yang relevan (langkah besar tutorial,
  fitur yang dibahas, game yang dibahas) — total yang wajar 2–5 gambar,
  bukan setiap paragraf.
- Gambar harus resmi dari sumber primer dan versinya cocok dengan isi
  (periksa halaman sumbernya, bukan hanya berkas gambarnya).
- Default sematkan URL resmi langsung. Salinan lokal `assets/` hanya bila
  izin distribusinya jelas dan platform target membutuhkannya.

Pola penyematan:

```markdown
![Alt deskriptif: produk/layar dan konteksnya](https://domain-resmi-vendor/path/gambar.webp)
*Caption singkat. Gambar resmi: [Nama Pemilik/Vendor] — [Nama Halaman Sumber](URL halaman sumber), diakses [tanggal].*
```

Catat juga di frontmatter `images[]`:

```yaml
images:
  - src: "https://domain-resmi-vendor/path/gambar.webp"
    alt: "Alt deskriptif yang sama dengan di isi"
    caption: "Caption singkat"
    credit: "Nama pemilik resmi"
    source_url: "URL halaman sumber resmi tempat gambar ditemukan"
    accessed_at: "2026-12-13"
    rights_note: "Hak cipta pada pemilik; disematkan dari URL resmi dengan atribusi"
```

Sebelum selesai periksa: URL gambar terbuka (200, bertipe gambar), halaman
sumbernya resmi dan cocok, alt text cocok dengan isi gambar, kredit dan
tanggal akses tercatat. Bila gambar resmi tidak ditemukan atau haknya
tidak jelas, gunakan placeholder `[GAMBAR RESMI: …]` +
`needs_verification` — jangan memakai gambar AI/stok/agregator sebagai
pengganti diam-diam.

## Paket Blogger untuk file `.md` (wajib menyertai)

Setiap artikel yang diserahkan sebagai berkas `.md` **wajib** disertai
paket Blogger berikut, kecuali pengguna meminta hanya `.md`, hanya
format non-file/chat, atau memberi path/platform lain secara eksplisit.
Bila pengguna memberi path lain, pertahankan struktur dalamnya.

Struktur baku:

```text
~/Work/artikel-blogger/
├── <slug>.md                  # naskah tinjau (tidak ditempel mentah ke Blogger)
├── <slug>.html                # fragmen HTML siap paste ke editor Blogger
└── images/
    └── <slug>/
        ├── 01-<deskripsi-singkat>.webp
        ├── 02-<deskripsi-singkat>.webp
        └── ...
```

### `<slug>.md` (naskah tinjau)

- Judul artikel sebagai heading 1; heading isi `##`/`###`; daftar dan blok
  kode fenced terverifikasi; lead dengan stamp versi + tanggal bila relevan.
- Gambar lokal ditulis relatif: `![alt](images/<slug>/<file>)` — berkasnya
  harus benar-benar ada. Gambar resmi dari web dinyatakan jujur sebagai
  preview resmi (bukan screenshot mesin penulis) di caption dan metadata,
  bila memang bukan tangkapan asli penulis.
- Di akhir berkas, blok komentar HTML `PAKET METADATA BLOGGER` berisi:
  judul SEO, slug/permalink, deskripsi penelusuran/meta description
  (**< 150 karakter**, dihitung dan dicantumkan jumlahnya), label,
  daftar gambar
  (file lokal → posisi → alt → kredit → status), dan claim ledger ringkas.
  Blok ini tidak ikut tampil sebagai isi dan tidak ikut ditempel mentah.

### `<slug>.html` (fragmen siap paste)

- Hanya fragmen isi artikel: **tanpa** `<!DOCTYPE html>`, `<html>`,
  `<head>`, `<body>`, dan tanpa `<h1>` — judul posting diisi di kolom
  judul editor Blogger; heading isi mulai `<h2>`.
- Tag yang dipakai: `h2`, `h3`, `p`, `ul`, `ol`, `li`, `a`, `strong`,
  `em`, `code`, `pre`, `blockquote` secukupnya. Tabel spek panjang boleh
  diringkas menjadi daftar berimbuhan tebal bila tema Blogger tidak
  menata tabel dengan baik.
- Kode dibungkus `<pre><code>…</code></pre>` dengan `<`, `>`, `&`
  di-escape (`&lt;`, `&gt;`, `&amp;`). Semua tautan menjadi `<a href="…">`.
  Tidak boleh ada sisa sintaks Markdown (`##`, `**`, backtick, `[]()`).
- **Gambar:** gambar lokal yang belum terunggah **tidak** ditulis sebagai
  `<img src="path-lokal">`, dan embed Markdown remote dari naskah `.md`
  tidak dipertahankan apa adanya. Tulis penanda komentar HTML pada posisi
  gambar yang memuat path lokal, alt, dan kredit/status, misalnya:

  ```html
  <!-- [GAMBAR RESMI: images/<slug>/01-<file>.webp | alt: "…" | kredit: Nama Pemilik Resmi — sisipkan via Insert Image di titik ini] -->
  ```

  Caption gambar tetap ditulis sebagai paragraf miring di bawah penanda.
  Pengguna menyisipkan berkas dari `images/<slug>/` lewat Insert Image
  editor Blogger tepat di titik penanda, lalu menghapus penandanya —
  Blogger kemudian meng-host gambar unggahannya sendiri. `<img>` hanya
  boleh dipakai bila URL-nya sudah ter-host secara sah (mis. URL
  `googleusercontent` hasil unggahan pengguna), bukan path lokal.
- Komentar HTML di awal berkas boleh menjelaskan cara pakai dan posisi
  penanda; komentar tidak tampil di posting terbit.

### Folder `images/<slug>/` (gambar siap upload)

- Unduh gambar resmi dari sumber primer (URL sudah diverifikasi 200 dan
  bertipe gambar sebelum diunduh) ke folder ini dengan nama bernomor
  deskriptif huruf kecil-tanda hubung (`01-…`, `02-…`), ekstensi mengikuti
  berkas asli (`.webp`, `.png`, `.jpg`).
- Sebelum serah terima periksa tiap berkas: ada, tidak kosong, bertipe
  gambar yang benar (`file`/metadata), dan dapat dibaca. Kompres hanya
  bila sangat besar dan keterbacaan teks UI tetap terjaga.
- Catat pemetaan di metadata naskah `.md` dan di frontmatter `images[]`
  naskah utama bila ada: `local_file` → posisi di artikel → alt →
  kredit → `source_url` → status (`foto resmi`, `preview resmi`,
  `screenshot asli penulis`, dst.). Jangan menyamarkan preview resmi
  sebagai screenshot asli.
- Folder gambar adalah artefak upload untuk pengguna; agent tidak
  mengunggah, menempel, atau mempublikasikan apa pun ke Blogger.

### Sinkronisasi dan serah terima

- `.md` dan `.html` wajib berisi artikel yang sama. Urutan kerja:
  tulis `.md` dulu, turunkan `.html` darinya. Setiap revisi memperbarui
  keduanya; jangan menyerahkan pasangan yang berbeda isi.
- Verifikasi sebelum serah terima: path gambar lokal di `.md` benar-benar
  ada; `.html` bebas sintaks Markdown; semua tag HTML tertutup
  berpasangan; semua `href` lengkap; tidak ada `<img src="path-lokal">`.
- Akhiri serah terima dengan baris eksplisit, misalnya:
  `Naskah: ~/Work/artikel-blogger/<slug>.md | File siap paste: ~/Work/artikel-blogger/<slug>.html (tempel ke tampilan HTML editor Blogger) | Gambar: ~/Work/artikel-blogger/images/<slug>/`
  disertai pemetaan gambar → posisi → alt, lalu pertanyaan:
  “Boleh publish / revisi apa?” Publish tetap keputusan dan tindakan
  pengguna di dashboard Blogger.

## Claim ledger ringkas (untuk Markdown lengkap)

Tambahkan di akhir naskah draft (bukan di tengah artikel terbit):

```yaml
claim_ledger:
  - claim: ""
    verification_status: ""
    source_ids: []
    caveat: ""
needs_verification: []
conflicts: []
corrections: []
```

Untuk mode JSON/klasifikasi saja, keluarkan ledger sebagai output tersendiri
sesuai permintaan; jangan memaksakannya ke artikel siap copy-paste.
