class ApiConfig {
  // WeatherAPI.com API anahtarınızı buraya ekleyin
  // https://www.weatherapi.com/ adresinden ücretsiz API anahtarı alabilirsiniz
  static const String weatherApiKey = '045b392e4a114be780754215250510';

  // API base URL'leri
  static const String weatherApiBaseUrl = 'https://api.weatherapi.com/v1';

  // API limitleri (ücretsiz plan için)
  static const int maxRequestsPerMinute = 1000000; // WeatherAPI ücretsiz plan limiti
  static const int maxRequestsPerDay = 1000000; // Günde 1 milyon istek

  // Veri çekme ayarları
  static const int maxDaysPerRequest = 30; // WeatherAPI günlük limit
  static const int batchSize = 30; // Her batch'te kaç gün veri çekilecek
  static const int maxHistoryYears = 14; // 2010'dan itibaren maksimum 14 yıl

  // Varsayılan koordinatlar (İstanbul)
  static const double defaultLatitude = 41.0082;
  static const double defaultLongitude = 28.9784;

  // Birim ayarları
  static const String temperatureUnit = 'metric'; // metric, imperial
  static const String language = 'tr'; // Türkçe için 'tr'

  // WeatherAPI özel ayarları
  static const bool includeAirQuality = true; // Hava kalitesi verisi
  static const bool includeAlerts = true; // Hava durumu uyarıları

  // Google Places API ayarları
  // https://console.cloud.google.com/ adresinden Google Places API anahtarı alabilirsiniz
  static const String googlePlacesApiKey = 'AIzaSyCjMAnGvA6zMkSg32i_kSQStkAEnou86Fo';

  // Google Maps ayarları
  static const String googleMapsApiKey = 'AIzaSyCjMAnGvA6zMkSg32i_kSQStkAEnou86Fo';
}
