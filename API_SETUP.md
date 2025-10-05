# Visual Crossing Weather API Kurulumu

## API Anahtarı Alma

1. [Visual Crossing Weather API](https://www.visualcrossing.com/weather-api/) sitesine gidin
2. "Sign Up For Free" butonuna tıklayın
3. Ücretsiz hesap oluşturun (günde 1000 ücretsiz kayıt)
4. API anahtarınızı alın

## API Anahtarını Ayarlama

`lib/services/visual_crossing_api_service.dart` dosyasını açın ve şu satırı bulun:

```dart
static const String _apiKey = 'YOUR_API_KEY'; // API anahtarınızı buraya ekleyin
```

`YOUR_API_KEY` yerine aldığınız API anahtarını yazın:

```dart
static const String _apiKey = 'gerçek_api_anahtarınız_buraya';
```

## Özellikler

### ✅ Tamamlanan Özellikler

- **10 Yıllık Geçmiş Veri**: Seçilen konum için son 10 yılın günlük hava durumu verileri
- **Mevcut Hava Durumu**: Anlık hava durumu bilgileri
- **15 Günlük Tahmin**: Gelecek 15 gün için hava durumu tahminleri
- **Hive Veritabanı**: Tüm veriler yerel Hive veritabanında saklanır
- **Veri İstatistikleri**: Veritabanındaki kayıt sayısı ve konum bilgileri

### 📊 Veri Alanları

Her hava durumu kaydı şu bilgileri içerir:

- **Sıcaklık**: Maksimum, minimum ve ortalama sıcaklık (°C)
- **Yağış**: Günlük yağış miktarı (mm)
- **Rüzgar**: Rüzgar hızı (m/s) ve yönü (derece)
- **Nem**: Nem oranı (%)
- **Basınç**: Atmosferik basınç (hPa)
- **Bulut Örtüsü**: Bulut örtüsü yüzdesi (%)
- **Koşullar**: Hava durumu açıklaması (güneşli, yağmurlu, vb.)

### 🗄️ Veritabanı Yapısı

- **Hive NoSQL Veritabanı**: Hızlı ve verimli yerel depolama
- **Otomatik Kod Üretimi**: `build_runner` ile Hive adapter'ları oluşturulur
- **Veri Sorgulama**: Konum, tarih aralığı ve diğer kriterlere göre arama

### 🚀 Kullanım

1. **Veri Yönetimi** sayfasına gidin
2. Konum seçin (dropdown veya haritadan)
3. İstediğiniz veri türünü seçin:
   - **10 Yıllık Geçmiş**: Uzun vadeli analiz için
   - **Mevcut Hava**: Anlık durum için
   - **15 Günlük Tahmin**: Gelecek planlama için
4. Butona tıklayın ve verilerin yüklenmesini bekleyin

### ⚠️ Önemli Notlar

- API anahtarı olmadan veri çekilemez
- Ücretsiz hesap günde 1000 kayıt ile sınırlıdır
- 10 yıllık veri çekimi uzun sürebilir (API limitleri nedeniyle)
- Veriler yerel olarak saklanır, internet bağlantısı sadece çekme sırasında gerekir

### 🔧 Geliştirici Notları

- Tüm servisler `async/await` yapısında
- Hata yönetimi ve kullanıcı bildirimleri mevcut
- Veritabanı işlemleri optimize edilmiş
- API rate limiting uygulanmış
