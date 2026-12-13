# Panduan Gaya Berita PC

## Bahasa umum

- Bahasa Indonesia yang jelas dan hemat; istilah teknis lazim tetap Inggris
  apa adanya (*driver*, *patch*, *benchmark*, *storage*).
- Satu istilah untuk satu konsep dalam satu naskah. Jangan berganti antara
  “pengaturan/setelan” atau “unduh/download” secara acak.
- Kalimat aktif untuk tutorial; kalimat berita yang subjeknya jelas
  (vendor, Microsoft, developer) dan bukan “katanya”.
- Hindari superlatif dan janji: “terbaik”, “terkencang”, “pasti lancar”,
  “worth it banget” hanya bila benar-benar kesimpulan uji yang dinyatakan
  sumbernya — dan tetap lebih aman dihindari.

## Nama produk dan versi

- Ikuti ejaan resmi vendor: kapitalisasi dan kapital model (mis. penulisan
  produk, OS, dan game persis seperti di halaman resmi).
- Bedakan nama keluarga produk dan varian: tulis varian/generasi bila klaim
  hanya berlaku padanya.
- Versi ditulis konsisten: sebut format sumber (build, patch, nomor driver)
  tanpa menerjemahkannya menjadi format lain.
- Akronim dijelaskan pada kemunculan pertama untuk level awam/menengah
  (NVMe, UEFI, TDP, SSD, API, FPS), lalu boleh disingkat.

## Satuan dan angka

- Jangan menukar satuan diam-diam: MB/s ≠ Mbps (1 byte = 8 bit), GB ≠ Gb.
- Perbandingan harus memakai unit dan definisi yang sama; bila sumber beda
  unit, konversikan secara eksplisit dan sebutkan.
- Ikuti pembulatan sumber; jangan mengarang desimal tambahan.
- Persen: sebutkan basisnya (“naik 20% dari generasi sebelumnya menurut
  vendor”) dan statusnya sebagai klaim vendor bila belum independen.
- Harga selalu dengan mata uang, wilayah, sifat harga (MSRP/pasar/promo),
  dan tanggal cek.

## Level penjelasan dan glosarium

- `awam`: definisi satu kalimat untuk tiap istilah kunci + satu analogi
  yang batasnya tidak menyesatkan + contoh yang dikenal pembaca umum.
- `menengah`: definisi tetap ada, analogi boleh lebih sedikit, detail
  kompatibilitas/versi lebih padat.
- `mahir`: langsung teknis, tetapi versi dan konteks uji tetap wajib.
- Glosarium mini hanya berisi istilah yang benar-benar dipakai naskah.
- Analogi tidak boleh mengubah fakta (spek Hdd/SSD dengan analogi lemari
  tetap harus menyebut kecepatan/interface resminya bila dibahas).

## Tutorial

- Langkah bernomor; satu langkah utama per nomor, keputusan penting diberi
  cabang (“Bila tombol tidak muncul, …”).
- Nama menu/tombol dalam tanda kutip persis seperti versi target; bila
  berbeda antarversi, sebutkan versi mana yang ditulis.
- Perintah terminal/kode: blok kode + satu kalimat penjelasan efek dan
  apakah perlu admin/sudo.
- Peringatan risiko **sebelum** langkah berisiko; dilarang memberi perintah
  hapus/format/registry/BIOS tanpa rollback dan backup.
- Screenshot tidak dikarang. Bila naskah butuh gambar, placeholder jujur:
  `[SCREENSHOT: menu X pada versi Y]` + saran alt text deskriptif.

## Judul dan SEO

- Judul memuat produk/peristiwa, bukan janji emosi. Kata “rumor”,
  “dilaporkan”, “menurut vendor” tidak boleh hilang demi klik.
- Dilarang clickbait numerik palsu (“7 trik rahasia”) bila isi tidak
  menyajikan tujuh trik yang benar-benar terverifikasi/didasarkan sumber.
- `seo_description`: ringkas, akurat, tanpa kata yang lebih kuat dari isi.
  Untuk deskripsi penelusuran Blogger wajib **< 150 karakter** (target
  aman 130–149): hitung karakter sebenarnya sebelum serah terima, dan
  bila lebih pendekkan daftar spek/frasanya tanpa menghapus penanda
  keakuratan seperti “hingga”, “mulai”, atau atribusi vendor.
- Slug kebab-case dari topik nyata; hindari kata pengisi.

## Atribusi

- Klaim vendor: “menurut [vendor]”, “klaim [developer] di store page-nya”.
- Hasil uji orang lain: nama penguji/media + konteks uji singkat.
- Bocoran: “menurut [sumber], belum dikonfirmasi [vendor] per [tanggal]”.
- Berita insiden keamanan: pisahkan klaim penyerang, pernyataan korban,
  dan temuan pemeriksa; jangan melebur menjadi satu kepastian.

## Gambar dan kredit — gambar/foto resmi untuk file `.md`

- **Resmi saja.** Ambil gambar hanya dari sumber primer: domain
  vendor/proyek, halaman produk, manual/dokumentasi resmi, *press/media
  kit*, atau store page resmi developer/publisher (Steam/Epic/GOG).
  Jangan mengambil dari blog, agregator, forum, atau mesin pencari gambar
  yang tidak jelas lisensi dan asal-usulnya.
- **Relevan dan sesuai versi.** Pilih hero produk, foto produk, screenshot
  antarmuka versi yang dibahas, atau artwork/screenshot game edisi yang
  dibahas. Screenshot versi lama tidak boleh menjadi bukti versi baru.
- **Sematkan dengan kredit.** Format Markdown:
  `![alt deskriptif](URL resmi)` diikuti caption satu baris miring berisi
  kredit pemilik + nama halaman sumber + tautan halaman sumber + tanggal
  akses bila relevan. Contoh pola ada di `references/output-template.md`.
- **Alt text informatif.** Deskripsikan isi gambar (produk, layar, konteks),
  bukan kata kunci dan bukan nama berkas mentah.
- **URL remote adalah default.** Sematkan URL resmi langsung agar kredit
  tetap menunjuk ke sumbernya. Salinan lokal di folder `assets/` di samping
  berkas `.md` hanya bila lisensi/izin distribusinya jelas dan platform
  target membutuhkannya; tetap sertakan kredit dan catatan hak di
  `images[]` frontmatter.
- **Dilarang:** gambar hasil generate AI yang disamarkan sebagai foto
  produk asli, foto stok yang diklaim sebagai produk terkait, crop yang
  menghapus watermark/kredit, atau gambar tanpa kredit yang diketahui.
- **Verifikasi sebelum selesai.** Buka URL gambar (harus 200 dan bertipe
  gambar), buka halaman sumbernya, dan pastikan alt text serta caption
  cocok dengan isi gambar yang sebenarnya.
- **Bila tidak ada gambar resmi yang layak** (tidak ditemukan atau hak
  pakainya tidak jelas), tulis placeholder eksplisit
  `[GAMBAR RESMI: …]` di posisi yang dimaksud dan catat di
  `needs_verification`. Jangan mengisi celah itu dengan gambar sembarang,
  dan jangan menghentikan penulisan artikel karena gambar.
- Jangan menampilkan artwork/screenshot pihak lain seolah milik naskah.
- **Untuk paket Blogger:** berkas resmi yang sudah diunduh disimpan di
  `images/<slug>/` di samping naskah. Di fragmen HTML siap paste, gambar
  belum terunggah itu ditulis sebagai penanda komentar
  `<!-- [GAMBAR RESMI: images/<slug>/<file> | alt: "…"] -->` pada
  posisinya — bukan `<img src="path-lokal">` dan bukan embed Markdown
  remote. Pengguna menyisipkannya lewat Insert Image Blogger di titik
  penanda. Spesifikasi lengkap: `references/output-template.md` bagian
  paket Blogger.
