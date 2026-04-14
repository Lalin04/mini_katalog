# Mini Katalog Uygulaması

Flutter eğitim projesi kapsamında geliştirilmiş Mini Katalog Uygulaması.

## Proje Açıklaması

Bu uygulama, Flutter ile mobil uygulama geliştirme eğitiminin final projesidir.
Kullanıcılar ürünleri kategorilere göre filtreleyebilir, arama yapabilir,
ürün detaylarını görüntüleyebilir ve sepete ürün ekleyebilir.

## Özellikler

- 🏠 Ana sayfa ile banner ve öne çıkan ürünler
- 🔍 Ürün arama ve kategori filtreleme
- 📦 GridView ile ürün kartları
- 📄 Ürün detay sayfası
- 🛒 Sepet sistemi (state simülasyonu)
- 🧭 Navigator ile sayfa geçişleri
- 📋 Route Arguments ile veri taşıma
- 🎨 Özel tema ve profesyonel UI tasarımı
- 📁 Doğru klasör yapısı (models, screens, widgets, data, theme)

## Kullanılan Flutter Sürümü

- Flutter SDK: >=3.0.0
- Dart SDK: >=3.0.0

## Çalıştırma Adımları

```bash
git clone <repo-url>
cd mini_katalog
flutter pub get
flutter run

mini_katalog/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── product.dart
│   ├── data/
│   │   └── product_data.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── product_list_screen.dart
│   │   ├── product_detail_screen.dart
│   │   └── cart_screen.dart
│   ├── widgets/
│   │   ├── product_card.dart
│   │   ├── banner_widget.dart
│   │   ├── category_chip.dart
│   │   └── cart_badge.dart
│   └── theme/
│       └── app_theme.dart
├── assets/
│   └── images/
│       └── (görseller buraya)
└── pubspec.yaml

---

## Uygulama Özellikleri Özet Tablosu

| Özellik | Durum |
|---|---|
| Widget yapısı (Stateless/Stateful) | ✅ |
| Sayfa geçişleri (Navigator.push/pop) | ✅ |
| Named Routes | ✅ |
| Route Arguments ile veri taşıma | ✅ |
| GridView ile ürün kartları | ✅ |
| ListView.builder ile listeleme | ✅ |
| JSON simülasyonu ve Model sınıfı | ✅ |
| fromJson / toJson | ✅ |
| Arama ve filtreleme | ✅ |
| Sepet sistemi (state güncelleme) | ✅ |
| Image.network ile görsel yükleme | ✅ |
| Proje klasör yapısı | ✅ |
| Özel tema (AppTheme) | ✅ |
| Row, Column, Container, Card, Padding, Expanded | ✅ |
| Profesyonel UI tasarımı | ✅ |

Görseller:
![Ana Sayfa](assets/images/secreenshot1_anasayfa.png)
![Ürün Detayı](assets/images/secreenshot2_ürünDetayı.png)
![Sepet](assets/images/secreenshot3_sepet.png)
