# Berita PC

**Tulis berita, artikel, materi pengetahuan, tutorial, dan review teknologi PC dengan agent AI — tepat versi, tepat spek, bergambar resmi, dan lengkap dengan paket Blogger siap paste. Aman: berhenti di draft, publish tetap olehmu.**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Version: 0.2.0](https://img.shields.io/badge/version-0.2.0-blue.svg)](CHANGELOG.md)
[![Skill format](https://img.shields.io/badge/format-SKILL.md-purple.svg)](#struktur-repo)

---

## Kenapa skill ini?

Berita teknologi PC itu mudah terlihat meyakinkan, tapi sulit dibuat benar: nama produk yang sama bisa beda varian dan generasi, harga berubah antarwilayah dan antar tanggal, FPS tanpa konteks setelan tidak berarti apa-apa, dan rumor spek mudah naik status menjadi “fakta” hanya karena banyak yang mengulang. Skill ini mengubah topik apa pun seputar komputer, sistem operasi, aplikasi, dan game PC menjadi artikel yang **tepat versi, terverifikasi, dan siap pakai**, lewat alur yang terkontrol:

```text
intake topik + jenis konten + produk/versi target
→ riset sumber primer (vendor, dokumentasi resmi, changelog, store page)
→ claim ledger teknis (versi, varian, spek, harga, kompatibilitas)
→ verifikasi satuan, konteks benchmark/FPS, harga bertanggal + wilayah
→ tulis sesuai jenis konten (berita / explainer / tutorial / review / fact-check)
→ gambar/foto resmi bercredit + klasifikasi otomatis
→ paket Blogger: <slug>.md + <slug>.html siap paste + folder gambar
→ serah terima draft — publish oleh pengguna
```

**Kelebihan utamanya:**

- **Akurasi versi dan varian.** Klaim wajib terkunci ke produk persis, generasi/SKU, versi/build, wilayah, dan tanggal. Yang belum terbukti ditandai `[PERLU VERIFIKASI]`, bukan dikarang.
- **Harga dan benchmark berkonteks.** Harga selalu dengan mata uang, wilayah, sifat harga (MSRP/pasar/promo), dan tanggal cek. FPS/spek selalu disertai hardware, resolusi, setelan, dan versi software — atau ditulis sebagai klaim sumber.
- **Rumor tetap rumor.** Status informasi dibedakan dengan tegas: resmi, dilaporkan media, bocoran, atau belum terkonfirmasi.
- **Gambar resmi, bukan karangan.** File `.md` menyertakan gambar/foto resmi dari sumber primer dengan alt text, caption, kredit, dan tautan sumber. Tidak ada gambar AI/stok yang disamarkan sebagai resmi.
- **Paket Blogger bawaan.** Setiap file `.md` disertai fragmen HTML siap paste + naskah pasangannya + folder `images/<slug>/` berisi gambar resmi yang tinggal di-upload lewat Insert Image Blogger. File `.md` tidak ditempel mentah.
- **Tutorial yang aman.** Syarat versi OS/aplikasi/game, peringatan risiko, dan langkah rollback wajib disebut sebelum langkah pertama.
- **Review netral.** Tanpa afiliasi, endorsement, atau rekomendasi beli mutlak — kelebihan, kekurangan, dan “cocok untuk siapa” berdasarkan bukti.
- **Aman.** Skill tidak posting otomatis, tidak memanggil API publishing, dan selalu berhenti di gerbang persetujuan.

`berita-pc` adalah skill reusable untuk OpenCode, Claude Code, Codex, dan agent AI lain yang membaca `SKILL.md` + references.

## Kapan dipakai

- Berita PC/laptop, hardware dan komponen, sistem operasi (Windows, Linux, macOS, ChromeOS), aplikasi/software desktop, driver, dan keamanan dasar.
- Artikel mendalam dan explainer/materi pengetahuan teknologi komputer.
- Tutorial/how-to dan pemecahan masalah dengan syarat versi wajib.
- Review dan perbandingan produk/game PC yang netral dan berbasis spek resmi serta pengujian yang sumbernya jelas.
- Fact-check rumor spek, harga, dan tanggal rilis.

Bukan untuk: berita umum non-teknologi (skill `skill-agent-berita`), workflow Blogger Omarchy penuh dengan screenshot asli `oma-use bg` dan SEO khusus Omarchy (skill `skill-postblog-omarchy`), mengubah desktop Omarchy secara langsung (skill `omarchy`), mengedit tema XML Blogger (skill `blogger-theme`), situs statis GitHub Pages (skill `make-website-git`), atau modul ajar Informatika SMA resmi (skill `skill-agent-guru-informatika-sma`). Skill ini juga tidak dipakai untuk crack, keygen, bajakan, bypass lisensi/DRM/anti-cheat, cheat game online, atau malware.

## Cara memasang

Prasyarat: tidak ada dependensi runtime khusus. Riset web memakai tools yang tersedia pada agent/harness yang dipakai; tanpa akses web, skill tetap menulis draft dan menandai klaim yang belum terverifikasi.

```bash
# 1. Ambil repo
git clone https://github.com/natedekaka/skill-berita-pc.git
cd skill-berita-pc

# 2. Pasang (symlink ke direktori skill agent)
./install.sh           # ke ~/.agents/skills/ (OpenCode dkk.)
./install.sh --all     # sekalian ke Claude Code, Codex, dan OpenCode global
```

Lalu mulai sesi agent baru (atau reload skills) agar skill terdaftar.

## Cara menggunakan

Panggil dengan `@berita-pc` atau sebutkan skill-nya secara eksplisit:

```text
@berita-pc Buat berita rilis laptop [model] terbaru. Ambil spek dari halaman
resmi vendor, pisahkan harga MSRP dan harga pasar per tanggal hari ini,
klasifikasikan otomatis, output Markdown + sumber. Jangan publishing.
```

```text
@berita-pc Tulis explainer perbedaan SSD SATA dan NVMe untuk pembaca awam,
dengan glosarium mini dan miskonsepsi MB/s vs Mbps. Sertakan sumber resmi.
```

```text
@berita-pc Buat tutorial mengatasi [error] di Windows 11 versi [build].
Wajib sebut syarat versi, risiko, dan rollback. Jangan mengarang nama menu.
```

```text
@berita-pc Fact-check rumor harga dan tanggal rilis game PC [judul].
Bedakan klaim resmi, laporan media, dan bocoran yang belum terkonfirmasi.
```

Hasilnya selalu berupa paket lengkap:

| Artefak | Kegunaan |
|---|---|
| Draft artikel (di chat dan/atau berkas `.md`) | Ditinjau sebelum apa pun diterbitkan |
| `<slug>.md` utama | Naskah Markdown dengan frontmatter + gambar resmi tersemat |
| `<slug>.md` + `<slug>.html` di `~/Work/artikel-blogger/` | Pasangan Blogger: naskah tinjau + fragmen HTML siap paste |
| Folder `images/<slug>/` | Berkas gambar resmi yang diunggah lewat Insert Image Blogger |
| Paket metadata | Judul SEO, slug, meta description, kategori, tag, alt text |
| Claim ledger + checklist | Bukti verifikasi dan status kesiapan publish |

Bahasa artikel: Indonesia, istilah teknis lazim tetap Inggris. Audiens default umum–menengah dengan level `awam` untuk materi pengetahuan. **Publish selalu dilakukan pengguna sendiri.**

## Cara menghapus

Lepas symlink-nya (folder repo tidak ikut terhapus):

```bash
cd berita-pc
./uninstall.sh           # lepas dari ~/.agents/skills/
./uninstall.sh --all     # lepas juga dari Claude Code, Codex, OpenCode global
```

Atau manual:

```bash
rm ~/.agents/skills/berita-pc
# lalu mulai sesi agent baru / reload skills
```

Bila ingin bersih total, hapus folder repo-nya setelah symlink dilepas:

```bash
rm -rf ~/Work/berita-pc   # sesuaikan dengan lokasi clone-mu
```

## Struktur repo

```text
berita-pc/
├── SKILL.md                        # instruksi inti agent
├── README.md                       # dokumen ini
├── CHANGELOG.md
├── LICENSE
├── install.sh                      # pasang symlink ke direktori skill agent
├── uninstall.sh                    # lepas symlink (repo tidak terhapus)
└── references/
    ├── tech-verification.md        # hierarki sumber teknologi & claim ledger teknis
    ├── taxonomy.md                 # kategori, tag, article_type, audiens/level
    ├── output-template.md          # frontmatter, template konten, gambar resmi, paket Blogger
    └── style-guide.md              # bahasa teknologi, satuan, glosarium, gambar & kredit
```

## Mode & batasan

- Mode saat ini: hasil akhir draft + metadata + file `.md` + paket Blogger (HTML siap paste + folder gambar); pengguna yang publish sendiri.
- Skill **tidak** posting otomatis, tidak memanggil Blogger API atau API publishing mana pun, dan tidak menjadwalkan posting.
- Skill tidak membuat crack, bajakan, bypass lisensi, atau instruksi berbahaya; berita faktual *tentang* keamanan tetap boleh bila bersumber dan tanpa instruksi jahat.
- Harga, spek, benchmark, dan status rilis selalu bertanggal dan berkonteks; bila sumber resmi tidak ditemukan, klaim ditandai `[PERLU VERIFIKASI]`, bukan dikarang.
- Gambar hanya gambar/foto resmi dari sumber primer bercredit. Gambar AI/stok tidak pernah disamarkan sebagai gambar resmi atau screenshot asli.

## Lisensi

MIT — lihat `LICENSE`.
