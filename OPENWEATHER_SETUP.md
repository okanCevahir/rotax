# WeatherAPI.com Kurulum Kılavuzu

Bu kılavuz, [WeatherAPI.com](https://www.weatherapi.com/) API'sini kullanarak 14 yıllık geçmiş hava durumu verilerini çekmek için gerekli adımları açıklar.

## 1. API Anahtarı Alma

1. [WeatherAPI.com](https://www.weatherapi.com/) web sitesine gidin
2. "Sign Up" butonuna tıklayarak ücretsiz hesap oluşturun
3. Email adresinizi doğrulayın
4. Dashboard'a gidin ve API anahtarınızı kopyalayın

## 2. API Anahtarını Yapılandırma

1. `lib/config/api_config.dart` dosyasını açın
2. `YOUR_WEATHERAPI_KEY_HERE` yerine aldığınız API anahtarını yazın:

```dart
static const String weatherApiKey = 'your_actual_api_key_here';
```

## 3. Bağımlılıkları Yükleme

Terminal'de proje dizininde şu komutu çalıştırın:

```bash
flutter pub get
```

## 4. Uygulamayı Çalıştırma

```bash
flutter run
```

## 5. Veri Çekme Seçenekleri

1. Uygulamayı açın
2. Ana ekranda "5 Yıllık Geçmiş Veri" butonuna tıklayın
3. İki seçenekten birini seçin:
   - **5 Yıllık Veri**: Son 5 yıl (hızlı)
   - **Maksimum Veri**: 2010-2024 (14 yıl, kapsamlı)
4. İşlem tamamlanana kadar bekleyin

## API Limitleri

### WeatherAPI.com Ücretsiz Plan
- **Günlük limit**: 1,000,000 API çağrısı
- **Dakikalık limit**: 1,000,000 API çağrısı
- **Geçmiş veri**: 2010 yılından itibaren (14+ yıl)
- **Yanıt süresi**: Ortalama 200ms
- **Veri kalitesi**: Yüksek çözünürlük (1-11 km)

### Veri Çekme Süreci
- Her gün için ayrı API çağrısı yapılır
- 5 yıl = yaklaşık 1,825 gün
- 14 yıl = yaklaşık 5,110 gün
- Toplam süre: 5-15 dakika (WeatherAPI'nin hızlı yanıt süresi sayesinde)

## Özellikler

### Çekilen Veriler
- **Sıcaklık**: Günlük minimum, maksimum ve ortalama (°C)
- **Rüzgar**: Ortalama rüzgar hızı (m/s)
- **Nem**: Ortalama nem oranı (%)
- **Yağış**: Günlük toplam yağış miktarı (mm)

### Veri İşleme
- Saatlik veriler günlük özetlere dönüştürülür
- Veriler yerel olarak saklanır
- Yıllık, aylık ve günlük analizler yapılabilir

### Veri Görüntüleme
- Yıllara göre gruplandırılmış veriler
- En sıcak, en soğuk ve en yağışlı günler
- Yıllık ortalama sıcaklık ve toplam yağış
- Detaylı günlük veriler

## Sorun Giderme

### API Anahtarı Hatası
```
WeatherAPI anahtarı geçersiz: 401
```
**Çözüm**: WeatherAPI anahtarınızı kontrol edin ve doğru şekilde yapılandırdığınızdan emin olun.

### İnternet Bağlantısı Hatası
```
İnternet bağlantısı yok
```
**Çözüm**: İnternet bağlantınızı kontrol edin.

### API Limiti Aşıldı
```
API isteği başarısız: 429
```
**Çözüm**: WeatherAPI'nin ücretsiz planı çok yüksek limitlere sahip olduğu için bu hata nadiren görülür. Eğer görürseniz, bir sonraki gün tekrar deneyin.

### Veri Çekme Hatası
```
Veri çekilirken hata: ...
```
**Çözüm**: 
1. WeatherAPI anahtarınızı kontrol edin
2. İnternet bağlantınızı kontrol edin
3. WeatherAPI.com servislerinin çalışır durumda olduğunu kontrol edin

## Dosya Yapısı

```
lib/
├── config/
│   └── api_config.dart          # API yapılandırması
├── models/
│   └── historical_weather_data.dart  # Veri modelleri
├── services/
│   ├── weatherapi_service.dart  # WeatherAPI.com servisi
│   └── weather_data_manager.dart     # Veri yönetimi
└── screens/
    └── historical_weather_screen.dart # Veri görüntüleme ekranı
```

## Gelişmiş Kullanım

### Belirli Koordinatlar İçin Veri Çekme
```dart
// 5 yıllık veri
final dataset = await WeatherDataManager.fetchAndCacheFiveYearData(
  latitude: 41.0082,  // İstanbul
  longitude: 28.9784,
);

// Maksimum geçmiş veri (2010-2024)
final maxDataset = await WeatherDataManager.fetchAndCacheMaxHistoricalData(
  latitude: 41.0082,
  longitude: 28.9784,
);
```

### Yıllık Veri Güncelleme
```dart
await WeatherDataManager.updateYearlyData(
  2023,  // Yıl
  41.0082,  // Enlem
  28.9784,  // Boylam
);
```

### Tahmin Verilerini Çekme
```dart
final forecastData = await WeatherDataManager.fetchForecastData(
  latitude: 41.0082,
  longitude: 28.9784,
);
```

### Mevcut Hava Durumu
```dart
final currentWeather = await WeatherDataManager.fetchCurrentWeather(
  latitude: 41.0082,
  longitude: 28.9784,
);
```

### Veri İstatistikleri
```dart
final stats = await WeatherDataManager.getDataStatistics();
print('Toplam gün: ${stats['totalDays']}');
print('Dosya boyutu: ${stats['fileSizeMB']} MB');
print('Provider: ${stats['provider']}');
print('Maksimum geçmiş yıl: ${stats['maxHistoryYears']}');
```

## WeatherAPI.com Avantajları

### OpenWeatherMap'e Göre Üstünlükler
- **Daha hızlı yanıt**: 200ms vs 1000ms+
- **Daha yüksek limitler**: 1M vs 1K günlük istek
- **Daha uzun geçmiş**: 2010'dan itibaren vs 5 yıl
- **Daha iyi veri kalitesi**: 1-11 km çözünürlük
- **Daha kapsamlı veri**: Hava kalitesi, uyarılar, astronomi
- **Daha iyi dokümantasyon**: Swagger, GitHub örnekleri

### Yeni Özellikler
- **14 günlük tahmin**: Gelecek hava durumu
- **Mevcut hava durumu**: Anlık veriler
- **Hava kalitesi**: PM2.5, PM10, O3, NO2, SO2, CO
- **Astronomi verileri**: Güneş doğuşu/batışı, ay evreleri
- **Uyarılar**: Hava durumu uyarıları

## Notlar

- Veriler yerel olarak saklanır ve internet bağlantısı olmadan görüntülenebilir
- Veri dosyası cihazın bellek alanında saklanır
- Veriler 7 günde bir otomatik olarak güncellenir
- API anahtarınızı güvenli tutun ve paylaşmayın
- WeatherAPI.com'un ücretsiz planı çok cömert limitlere sahiptir
