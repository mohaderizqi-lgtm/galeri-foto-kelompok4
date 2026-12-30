# Galeri Foto

Aplikasi mobile berbasis Flutter untuk mengelola koleksi foto secara online maupun lokal.

## Anggota Kelompok

| Nama                 | Peran |
| Moch Ade Risqi       | Repository & Integrasi |
| Vera Dwi Putriani    | Data & Halaman Galeri |
| Wanda Riskiani Nandu | Form & Dokumentasi |

## Fitur
- Menampilkan dan mencari foto.
- Menambah dan mengedit foto.
- Menghapus foto.
- Melihat detail foto.
- Penyimpanan online (Supabase) dan lokal (SQLite).

## Teknologi
- Flutter & Dart
- Supabase
- SQLite
- GitHub

## Struktur Proyek

```text
galerifoto/
├── android/
├── ios/
├── lib/
│   ├── models/
│   │   └── photo.dart
│   ├── services/
│   │   ├── photo_service.dart
│   │   ├── supabase_photo_service.dart
│   │   └── sqlite_photo_service.dart
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── detail_page.dart
│   │   └── form_page.dart
│   ├── widgets/
│   ├── app_info.dart
│   └── main.dart
├── supabase/
│   └── setup.sql
├── .gitignore
├── env.example.json
├── env.json
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## Cara Setup

**1. Clone repository**

```bash
git clone [URL_REPOSITORY]
cd galerifoto
```

**2. Install dependencies**

```bash
flutter pub get
```

**3. Konfigurasi Supabase**

- Buat project di Supabase.
- Buka menu SQL Editor.
- Jalankan file `supabase/setup.sql`.
- Ambil Project URL dan anon key dari Supabase.
- Salin `env.example.json` menjadi `env.json`.
- Isi URL dan anon key sesuai project Supabase.

**4. Jalankan aplikasi**

```bash
flutter run --dart-define-from-file=env.json
```

## Catatan Keamanan

- Jangan mengunggah `env.json` ke GitHub.
- Gunakan `env.example.json` tanpa kunci asli.
- Jangan membagikan `service_role key`.