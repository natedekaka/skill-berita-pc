# Changelog

## 0.2.1 — 2026-12-13

- Deskripsi penelusuran Blogger (`seo_description`/meta description)
  kini wajib **< 150 karakter** dan dihitung sebelum serah terima
  (target aman 130–149). Aturan ditambahkan di `SKILL.md` bagian judul/
  SEO, `references/style-guide.md`, dan spesifikasi metadata paket
  Blogger di `references/output-template.md`.

## 0.2.0 — 2026-12-13

- Setiap artikel berkas `.md` kini wajib disertai **paket Blogger**:
  fragmen HTML siap paste (`<slug>.html`), naskah `.md` pasangannya yang
  sinkron, dan folder `images/<slug>/` berisi gambar resmi siap upload.
- Spesifikasi paket Blogger ditambahkan di `SKILL.md` (keputusan default
  poin 8, format output, checklist) dan `references/output-template.md`;
  aturan penanda `[GAMBAR RESMI: …]` di HTML ditambahkan di
  `references/style-guide.md`.
- Installer ditingkatkan mengikuti pola repo skill lain: dukungan
  `--all` dan `SKILL_INSTALL_DIR`, plus `uninstall.sh` yang hanya
  melepas symlink milik repo ini.
- README publik ditulis ulang mengikuti pola repo skill lain:
  deskripsi, cara memasang, cara menggunakan, cara menghapus, struktur
  repo, mode & batasan, dan lisensi.

## 0.1.1 — 2026-12-13

- File `.md` wajib menyertakan gambar/foto resmi dari sumber primer bila
  tersedia, dengan alt text, caption, kredit, tautan sumber, dan tanggal
  akses. Bila gambar resmi tidak ditemukan atau haknya tidak jelas,
  gunakan placeholder `[GAMBAR RESMI: …]` + `needs_verification`.
- Field `images[]` ditambahkan ke template frontmatter; aturan gambar
  diperluas di `references/style-guide.md` dan
  `references/output-template.md`.

## 0.1.0 — 2026-12-13

Rilis awal.

- Instruksi inti: berita, artikel, explainer/materi pengetahuan,
  tutorial/how-to, review netral, dan fact-check khusus PC/laptop —
  hardware, sistem operasi, aplikasi desktop, driver, keamanan dasar,
  dan game PC.
- Fast-Accuracy teknologi: hierarki sumber primer vendor/changelog/store
  resmi, claim ledger versi/varian/spek/harga/kompatibilitas, konteks
  benchmark/FPS, harga bertanggal dan berwilayah, status resmi-vs-rumor.
- Keputusan default: lingkup PC saja, review netral tanpa afiliasi,
  tutorial wajib versi + rollback, output Markdown netral, audiens
  umum–menengah.
- Referensi: verifikasi teknis, taksonomi Berita PC, template output
  per jenis konten, dan panduan gaya.
