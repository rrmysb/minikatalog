# TechStore - Mini Katalog Uygulaması

Flutter kullanılarak geliştirilmiş temel seviye bir teknoloji mağazası mobil katalog uygulamasıdır. Kullanıcıların ürünleri kategori, marka ve fiyat aralığına göre filtreleyebildiği, fiyata göre sıralayabildiği, ürün detaylarını inceleyebildiği ve sepet simülasyonu gerçekleştirebildiği sade ve modern bir arayüz sunar.

## Özellikler
- **Keşfet ve Gelişmiş Filtreleme:** `GridView` yapısı ile ürün kartlarının listelenmesi; anlık arama, kategori sekmeleri (`Telefon`, `Televizyon`, `Aksesuar`), marka seçimi (`Apple`, `Samsung`, `LG`), fiyat aralığı filtreleme ve fiyata göre sıralama (`Düşükten Yükseğe` / `Yüksekten Düşüğe`).
- **Ürün Detay Ekranı:** Named Routes ve Route Arguments ile taşınan ürün verilerinin, marka/kategori etiketlerinin ve ürün açıklamalarının görüntülenmesi.
- **Sepet Simülasyonu:** Sepete ürün ekleme, adet güncelleme/çıkarma, dinamik toplam tutar (`€`) hesaplama ve demo sipariş tamamlama simülasyonu.
- **Veri Yönetimi:** Yerel JSON (`assets/data/products.json`) kaynağından veri okuma ve model dönüşümü (`fromJson` / `toJson`).

## Kullanılan Flutter Sürümü
- **Flutter:** 3.50.3 (Stable)
- **Dart:** 3.14.3
- **Kullanılan Paketler:** Yalnızca `package:flutter/material.dart` (ekstra üçüncü parti paket kullanılmamıştır).

## Çalıştırma Adımları
1. Depoyu bilgisayarınıza klonlayın:
   ```bash
   git clone [https://github.com/rrmysb/minikatalog.git](https://github.com/rrmysb/minikatalog.git)
   cd minikatalog