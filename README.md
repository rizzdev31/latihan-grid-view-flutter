# Latihan Grid View Flutter

Aplikasi mobile Flutter yang menampilkan produk dalam format grid view yang interaktif. Project ini adalah demonstrasi penggunaan `GridView` widget untuk membuat UI yang responsif dan user-friendly.

## 📱 Fitur Aplikasi

- **Grid View Layout**: Menampilkan daftar produk dalam grid dengan 2 kolom
- **Kategori Produk**: Filter produk berdasarkan kategori (Semua, Elektronik, Audio, Wearable, Aksesoris)
- **Detail Produk**: Tampilan modal/bottom sheet untuk melihat detail produk
- **Rating & Harga**: Setiap produk menampilkan rating bintang dan harga
- **Tombol Keranjang**: Fitur add to cart yang intuitif
- **Responsive Design**: Desain yang responsif untuk berbagai ukuran layar

## 📸 Screenshot

### Halaman Utama
![Screenshot 1](screenshot_1.png "Halaman Produk dengan GridView")
Menampilkan daftar produk elektronik dalam format grid dengan kategori filter di bagian atas.

### Browse Kategori
![Screenshot 2](screenshot_2.png "Browse Kategori Produk")
Menampilkan berbagai kategori produk seperti wearable, aksesori, dan elektronik lainnya.

### Product Overlay
![Screenshot 3](screenshot_3.png "Product Overlay/Modal")
Menampilkan detail produk dalam modal saat user mengetuk item tertentu.

### Toast Notification
![Screenshot 4](screenshot_4.png "Toast Notification")
Menampilkan notifikasi ketika user menambahkan produk ke keranjang.

## 🛠️ Teknologi yang Digunakan

- **Flutter**: Framework untuk cross-platform mobile development
- **Dart**: Bahasa pemrograman untuk Flutter
- **Material Design**: Design system untuk UI components

## 🚀 Cara Menjalankan Project

### Prasyarat
- Flutter SDK (versi 2.0 atau lebih baru)
- Dart SDK
- Android Studio atau Xcode (untuk emulator)

### Langkah-langkah

1. **Clone Repository**
   ```bash
   git clone https://github.com/rizzdev31/latihan-grid-view-flutter.git
   cd latihan-grid-view-flutter
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run Aplikasi**
   ```bash
   flutter run
   ```

4. **Build Release (Opsional)**
   ```bash
   flutter build apk     # untuk Android
   flutter build ios     # untuk iOS
   ```

## 📁 Struktur Project

```
lib/
├── main.dart              # Entry point aplikasi
├── screens/
│   └── home_screen.dart   # Halaman utama dengan GridView
├── widgets/
│   └── product_card.dart  # Widget untuk card produk
├── models/
│   └── product.dart       # Model data produk
└── data/
    └── products.dart      # Data produk dummy
```

## 🎯 Widget Utama

### GridView
```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
  ),
  itemCount: products.length,
  itemBuilder: (context, index) {
    return ProductCard(product: products[index]);
  },
)
```

### Product Card Widget
Menampilkan setiap produk dengan informasi:
- Gambar produk
- Nama produk
- Kategori
- Rating (bintang)
- Harga
- Tombol tambah ke keranjang

## 💡 Fitur yang Dapat Dikembangkan

- [ ] Integrasi dengan backend API
- [ ] Shopping cart functionality
- [ ] User authentication
- [ ] Wishlist/Favorit
- [ ] Search functionality
- [ ] Product reviews dan comments
- [ ] Payment gateway integration
- [ ] Order history

## 📚 Pembelajaran dari Project Ini

Project ini mencakup pembelajaran tentang:
- Penggunaan `GridView.builder` untuk list yang efisien
- State management dengan `setState`
- Conditional rendering berdasarkan kategori
- Handling user interactions
- Styling dan theming di Flutter
- Dialog/Modal implementation

## 🤝 Kontribusi

Jika Anda ingin berkontribusi pada project ini:

1. Fork repository
2. Buat branch fitur baru (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan Anda (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## 📝 Lisensi

Project ini open source dan bebas digunakan untuk tujuan pembelajaran.

## 📧 Kontak

- GitHub: [@rizzdev31](https://github.com/rizzdev31)
- Email: [Hubungi via GitHub](https://github.com/rizzdev31)

## 📖 Referensi

- [Flutter Documentation - GridView](https://api.flutter.dev/flutter/widgets/GridView-class.html)
- [Flutter Layout Guide](https://docs.flutter.dev/development/ui/layout)
- [Material Design Guidelines](https://material.io/design)

---

**Dibuat dengan ❤️ menggunakan Flutter**