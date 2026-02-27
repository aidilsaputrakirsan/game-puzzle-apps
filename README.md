# 🧩 Puzzle Kids - Game Puzzle untuk Anak

Game puzzle **2x2 drag-and-drop** untuk anak usia 3 tahun, dibuat dengan **Flutter + Flame Engine**.

![Home Screen](docs/home.png)

---

## 📋 Prasyarat (Apa yang Perlu Diinstall)

### 1. Flutter SDK (Sudah Terinstall)
- **Lokasi**: `C:\flutter\`
- **Sudah di PATH**: Ya ✅
- **Verifikasi**: Buka terminal/PowerShell, ketik:
  ```bash
  flutter --version
  flutter doctor
  ```
- **Catatan**: Flutter SDK ini bisa dipakai untuk **SEMUA project Flutter** (tidak perlu install ulang)

### 2. Chrome Browser
- Sudah ada di PC Anda ✅
- Digunakan untuk testing via web

### 3. Android Studio (Opsional)
- Diperlukan jika ingin:
  - Testing di **Android Emulator**
  - Build **APK** untuk install di HP Android
- Download: https://developer.android.com/studio

---

## 🚀 Cara Menjalankan

### Di Browser (Cara Tercepat)
```bash
# Masuk ke folder project
cd c:\laragon\www\Materi-Presentasi\game-puzzle-apps

# Jalankan di Chrome
flutter run -d chrome
```

### 📱 Testing Tampilan Mobile di Chrome
1. Buka app di Chrome (`localhost:8080`)
2. Tekan **F12** (Developer Tools)
3. Klik icon 📱 **Toggle Device Toolbar** (pojok kiri atas DevTools)
4. Pilih device: iPhone SE, Pixel 7, dll
5. Sekarang tampilannya seperti di HP!

### Di Android Emulator (Perlu Android Studio)
```bash
flutter run -d android
```

### Di HP Android Langsung (Perlu USB)
1. Aktifkan **Developer Options** di HP
2. Aktifkan **USB Debugging**
3. Sambungkan HP via USB
4. Jalankan:
```bash
flutter run -d <device_id>
```

### Build APK (untuk Install di HP)
```bash
flutter build apk
```
File APK akan ada di: `build/app/outputs/flutter-apk/app-release.apk`

### Build iOS (Perlu Mac)
```bash
flutter build ipa
```

---

## 📁 Struktur Project

```
game-puzzle-apps/
├── lib/                        # Kode utama
│   ├── main.dart               # Entry point aplikasi
│   ├── screens/                # Layar-layar game
│   │   ├── home_screen.dart    # Halaman utama
│   │   ├── level_select_screen.dart  # Pilih puzzle
│   │   ├── puzzle_screen.dart  # Gameplay drag-and-drop
│   │   └── celebration_screen.dart   # Layar kemenangan
│   ├── widgets/                # Widget reusable
│   │   └── animated_widgets.dart     # Confetti, bounce, pulse
│   └── utils/                  # Utilities
│       ├── app_colors.dart     # Warna-warna
│       ├── app_theme.dart      # Typography & tema
│       ├── audio_manager.dart  # Pengaturan suara
│       └── puzzle_data.dart    # Data puzzle hewan
├── assets/                     # Asset game
│   ├── images/                 # Gambar puzzle (cat, dog, fish, bird)
│   └── audio/                  # File suara (placeholder)
├── pubspec.yaml                # Dependencies & konfigurasi
└── README.md                   # File ini
```

---

## 📦 Dependencies (Package yang Dipakai)

| Package | Versi | Fungsi |
|---------|-------|--------|
| `flame` | ^1.23.0 | Game engine untuk Flutter |
| `flame_audio` | ^2.10.6 | Audio player (SFX & musik) |
| `google_fonts` | ^6.2.1 | Font BubblegumSans (child-friendly) |

Install semua dependencies:
```bash
flutter pub get
```

---

## 🎮 Fitur Game

- 🏠 **Home Screen**: Tombol MAIN! besar dengan animasi
- 🐱🐶🐟🐦 **4 Puzzle Hewan**: Kucing, Anjing, Ikan, Burung
- 🧩 **Puzzle 2x2**: Drag potongan dari tray ke grid
- ✅ **Feedback**: Centang hijau jika benar, getar jika salah
- 🎉 **Celebration**: Confetti + bintang saat menang
- ⚙️ **Parental Gate**: Tekan lama icon settings (anak tidak bisa akses)
- 📱 **Portrait Only**: Terkunci mode portrait

---

## 🔄 Membuat Project Flutter Baru (untuk Project Lain)

Karena Flutter sudah terinstall, Anda bisa langsung buat project baru:

```bash
# Buat project baru
flutter create --project-name nama_project --org com.nama_anda nama_folder

# Masuk ke folder
cd nama_folder

# Jalankan
flutter run -d chrome
```

---

## 📝 Catatan

- **Audio**: File audio saat ini placeholder (silent). Ganti dengan file asli dari [Kenney.nl](https://kenney.nl)
- **Gambar**: Gambar puzzle saat ini AI-generated. Bisa diganti dengan asset dari [Kenney.nl](https://kenney.nl)
- **Font**: Menggunakan Google Fonts (auto-download saat runtime)
