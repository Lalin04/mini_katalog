import '../models/product.dart';

class ProductData {
  // JSON simülasyonu - Eğitim amaçlı sabit veri
  static final List<Map<String, dynamic>> _rawJsonData = [
    {
      "id": 1,
      "name": "Kablosuz Bluetooth Kulaklık",
      "description":
          "Yüksek kaliteli ses deneyimi sunan kablosuz bluetooth kulaklık. "
              "Aktif gürültü engelleme teknolojisi ile dış sesleri minimuma indirir. "
              "30 saate kadar pil ömrü ve hızlı şarj desteği ile gün boyu müzik keyfi. "
              "Ergonomik tasarımı sayesinde uzun süreli kullanımda bile konfor sağlar.",
      "price": 599.99,
      "oldPrice": 899.99,
      "imageUrl": "https://picsum.photos/seed/headphone/400/400",
      "category": "Elektronik",
      "rating": 4.5,
      "reviewCount": 234,
      "isFeatured": true,
      "tags": ["bluetooth", "kablosuz", "kulaklık"]
    },
    {
      "id": 2,
      "name": "Akıllı Fitness Saat",
      "description":
          "Sağlığınızı ve fitness hedeflerinizi takip eden akıllı saat. "
              "Kalp ritmi ölçümü, adım sayar, uyku takibi ve 20'den fazla spor modu. "
              "Su geçirmez tasarımı ile yüzme yaparken bile kullanabilirsiniz. "
              "5 gün pil ömrü ve şık tasarımı ile her tarza uyum sağlar.",
      "price": 1299.99,
      "oldPrice": 1799.99,
      "imageUrl": "https://picsum.photos/seed/smartwatch/400/400",
      "category": "Elektronik",
      "rating": 4.7,
      "reviewCount": 567,
      "isFeatured": true,
      "tags": ["akıllı saat", "fitness", "spor"]
    },
    {
      "id": 3,
      "name": "Organik Yeşil Çay Seti",
      "description":
          "Doğal ve organik yeşil çay koleksiyonu. 5 farklı yeşil çay çeşidi içerir. "
              "Antioksidan bakımından zengin yapısıyla sağlıklı yaşam destekçiniz. "
              "Premium kalite çay yaprakları özenle seçilmiş ve paketlenmiştir.",
      "price": 149.99,
      "oldPrice": 199.99,
      "imageUrl": "https://picsum.photos/seed/greentea/400/400",
      "category": "Gıda",
      "rating": 4.3,
      "reviewCount": 89,
      "isFeatured": false,
      "tags": ["çay", "organik", "sağlıklı"]
    },
    {
      "id": 4,
      "name": "Taşınabilir Bluetooth Hoparlör",
      "description":
          "Kompakt ve güçlü taşınabilir hoparlör. 360 derece ses yayılımı ile "
              "her yönden mükemmel ses kalitesi. IPX7 su geçirmez sertifikası ile "
              "havuz başında veya duşta bile kullanabilirsiniz. 12 saat pil ömrü.",
      "price": 449.99,
      "oldPrice": 649.99,
      "imageUrl": "https://picsum.photos/seed/speaker/400/400",
      "category": "Elektronik",
      "rating": 4.6,
      "reviewCount": 345,
      "isFeatured": true,
      "tags": ["hoparlör", "bluetooth", "taşınabilir"]
    },
    {
      "id": 5,
      "name": "Doğal Bambu Yoga Matı",
      "description":
          "Çevre dostu bambu liflerinden üretilmiş yoga matı. "
              "Kaymaz yüzeyi ile güvenli egzersiz imkanı sağlar. "
              "6mm kalınlığı ile mükemmel yastıklama sunar. "
              "Taşıma kayışı ile kolay taşınabilir.",
      "price": 299.99,
      "oldPrice": 0,
      "imageUrl": "https://picsum.photos/seed/yogamat/400/400",
      "category": "Spor",
      "rating": 4.4,
      "reviewCount": 156,
      "isFeatured": false,
      "tags": ["yoga", "spor", "doğal"]
    },
    {
      "id": 6,
      "name": "Paslanmaz Çelik Termos",
      "description":
          "Çift cidarlı vakum yalıtım teknolojisi ile içeceklerinizi "
              "12 saat sıcak, 24 saat soğuk tutar. 500ml kapasiteli, "
              "BPA içermeyen güvenli malzeme. Sızdırmaz kapak tasarımı.",
      "price": 179.99,
      "oldPrice": 249.99,
      "imageUrl": "https://picsum.photos/seed/thermos/400/400",
      "category": "Mutfak",
      "rating": 4.8,
      "reviewCount": 412,
      "isFeatured": true,
      "tags": ["termos", "mutfak", "paslanmaz çelik"]
    },
    {
      "id": 7,
      "name": "LED Masa Lambası",
      "description":
          "Göz yormayan LED teknolojisi ile çalışma ve okuma için ideal. "
              "5 farklı parlaklık seviyesi ve 3 renk sıcaklığı ayarı. "
              "Dokunmatik kontrol paneli ve USB şarj portu. "
              "Esnek gövde yapısı ile istediğiniz açıya ayarlayabilirsiniz.",
      "price": 349.99,
      "oldPrice": 449.99,
      "imageUrl": "https://picsum.photos/seed/desklamp/400/400",
      "category": "Ev & Yaşam",
      "rating": 4.2,
      "reviewCount": 198,
      "isFeatured": false,
      "tags": ["lamba", "LED", "masa lambası"]
    },
    {
      "id": 8,
      "name": "Profesyonel Çizim Tableti",
      "description":
          "8192 basınç seviyesi ile doğal kalem hissi sunan çizim tableti. "
              "10 x 6 inç aktif çizim alanı. Tüm popüler tasarım programları ile uyumlu. "
              "Şarj gerektirmeyen kalem ve 8 özelleştirilebilir kısayol tuşu.",
      "price": 899.99,
      "oldPrice": 1199.99,
      "imageUrl": "https://picsum.photos/seed/drawtablet/400/400",
      "category": "Elektronik",
      "rating": 4.6,
      "reviewCount": 287,
      "isFeatured": true,
      "tags": ["tablet", "çizim", "tasarım"]
    },
    {
      "id": 9,
      "name": "Pamuklu Spor Havlusu",
      "description":
          "Yüksek emicilik özelliğine sahip %100 pamuklu spor havlusu. "
              "Antibakteriyel özelliği ile hijyenik kullanım sağlar. "
              "Hızlı kuruma teknolojisi. Kompakt tasarımı ile spor çantanızda "
              "az yer kaplar.",
      "price": 79.99,
      "oldPrice": 119.99,
      "imageUrl": "https://picsum.photos/seed/sporttowel/400/400",
      "category": "Spor",
      "rating": 4.1,
      "reviewCount": 93,
      "isFeatured": false,
      "tags": ["havlu", "spor", "pamuk"]
    },
    {
      "id": 10,
      "name": "Mekanik Oyuncu Klavyesi",
      "description":
          "RGB aydınlatmalı mekanik oyuncu klavyesi. Cherry MX eşdeğeri switchler "
              "ile hassas tuş tepkisi. Anti-ghosting ve N-Key rollover desteği. "
              "Alüminyum alaşım gövde ile dayanıklı yapı. "
              "Çıkarılabilir bilek desteği ile ergonomik kullanım.",
      "price": 749.99,
      "oldPrice": 999.99,
      "imageUrl": "https://picsum.photos/seed/keyboard/400/400",
      "category": "Elektronik",
      "rating": 4.5,
      "reviewCount": 678,
      "isFeatured": true,
      "tags": ["klavye", "mekanik", "oyuncu"]
    },
    {
      "id": 11,
      "name": "El Yapımı Seramik Kupa",
      "description":
          "Zanaatkar elinden çıkmış el yapımı seramik kupa. "
              "350ml kapasiteli, mikrodalga ve bulaşık makinesine uygun. "
              "Her biri benzersiz desen ve renk tonlarına sahiptir. "
              "Kahve ve çay keyfinize estetik bir dokunuş katın.",
      "price": 89.99,
      "oldPrice": 0,
      "imageUrl": "https://picsum.photos/seed/ceramicmug/400/400",
      "category": "Mutfak",
      "rating": 4.9,
      "reviewCount": 45,
      "isFeatured": false,
      "tags": ["kupa", "seramik", "el yapımı"]
    },
    {
      "id": 12,
      "name": "Katlanır Sırt Çantası",
      "description":
          "Ultra hafif ve katlanabilir sırt çantası. 20L kapasiteli, "
              "su geçirmez naylon kumaş. Kullanılmadığında avuç içi kadar küçük "
              "bir boyuta katlanır. Günlük kullanım ve seyahat için ideal. "
              "Yansıtıcı şeritler ile gece güvenliği.",
      "price": 199.99,
      "oldPrice": 299.99,
      "imageUrl": "https://picsum.photos/seed/backpack/400/400",
      "category": "Spor",
      "rating": 4.3,
      "reviewCount": 210,
      "isFeatured": false,
      "tags": ["çanta", "sırt çantası", "katlanır"]
    },
  ];

  // JSON simülasyonundan Product listesi oluşturma
  static List<Product> getAllProducts() {
    return _rawJsonData.map((json) => Product.fromJson(json)).toList();
  }

  // Kategoriye göre filtreleme
  static List<Product> getProductsByCategory(String category) {
    return getAllProducts()
        .where((product) => product.category == category)
        .toList();
  }

  // Öne çıkan ürünleri getirme
  static List<Product> getFeaturedProducts() {
    return getAllProducts()
        .where((product) => product.isFeatured)
        .toList();
  }

  // ID ile ürün bulma
  static Product? getProductById(int id) {
    try {
      return getAllProducts().firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }

  // Arama fonksiyonu
  static List<Product> searchProducts(String query) {
    final lowerQuery = query.toLowerCase();
    return getAllProducts().where((product) {
      return product.name.toLowerCase().contains(lowerQuery) ||
          product.description.toLowerCase().contains(lowerQuery) ||
          product.category.toLowerCase().contains(lowerQuery) ||
          product.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  // Tüm kategorileri getirme
  static List<String> getAllCategories() {
    final categories =
        getAllProducts().map((product) => product.category).toSet().toList();
    categories.sort();
    return categories;
  }
}