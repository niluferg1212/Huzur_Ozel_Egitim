# Huzur Randevu

Özel eğitim temalı, Flutter ile geliştirilmiş basit bir ders katalog uygulaması. Mobil Uygulama Geliştirme eğitimi bitirme projesidir. Tüm ders, fiyat ve isim verileri kurgusaldır ve eğitim amaçlıdır.

## Özellikler

- Ders listesi (GridView), arama ve Bireysel/Grup filtresi
- Ders detay sayfası (Route Arguments ile veri taşıma)
- Sepet: ekleme, çıkarma, toplam tutar
- Favoriler
- HTTP GET ile ders verisinin internetten çekilmesi (başarısız olursa `assets/data/lessons.json` yedeği)
- Local Storage (`shared_preferences`) ile sepet ve favorilerin kalıcı saklanması

## Kullanılan Flutter sürümü

`[flutter --version komutunun ilk satırını buraya yaz, örnek: Flutter 3.x.x]`

## Kullanılan paketler

- `http`
- `shared_preferences`

## Çalıştırma adımları

```bash
git clone https://github.com/niluferg1212/huzur_randevu.git
cd huzur_randevu
flutter pub get
flutter run
```

Tarayıcıda denemek için: `flutter run -d chrome`

## Klasör yapısı

```
lib/
  main.dart            uygulama ve route tanımları
  theme.dart           renkler ve tema
  models/              Lesson sınıfı (fromJson / toJson)
  services/            HTTP GET ve Local Storage işlemleri
  state/               sepet ve favorilerin ortak durumu
  screens/             ekranlar
  widgets/             tekrar kullanılan parçalar
assets/
  data/lessons.json    ders verisi
  images/              görseller
```

## Ekran görüntüleri

`[Ekran görüntülerini screenshots/ klasörüne koyup buraya ekle]`
