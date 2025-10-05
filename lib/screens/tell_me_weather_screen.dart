import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TellMeWeatherScreen extends StatefulWidget {
  final double? selectedLatitude;
  final double? selectedLongitude;

  const TellMeWeatherScreen({
    super.key,
    this.selectedLatitude,
    this.selectedLongitude,
  });

  @override
  State<TellMeWeatherScreen> createState() => _TellMeWeatherScreenState();
}

class _TellMeWeatherScreenState extends State<TellMeWeatherScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Tarih seçimi için
  DateTime _selectedDate = DateTime.now();

  // Şehir bilgileri
  String _selectedCity = 'İstanbul';

  // Hava durumu verileri
  Map<String, dynamic>? currentWeatherData;
  bool _isLoadingWeather = false;

  // Şehir listesi
  final List<Map<String, dynamic>> _cities = [
    {'name': 'İstanbul', 'latitude': 41.0082, 'longitude': 28.9784},
    {'name': 'Ankara', 'latitude': 39.9334, 'longitude': 32.8597},
    {'name': 'İzmir', 'latitude': 38.4192, 'longitude': 27.1287},
    {'name': 'Bursa', 'latitude': 40.1826, 'longitude': 29.0665},
    {'name': 'Antalya', 'latitude': 36.8969, 'longitude': 30.7133},
    {'name': 'Adana', 'latitude': 37.0000, 'longitude': 35.3213},
    {'name': 'Konya', 'latitude': 37.8667, 'longitude': 32.4833},
    {'name': 'Gaziantep', 'latitude': 37.0662, 'longitude': 37.3833},
    {'name': 'Şanlıurfa', 'latitude': 37.1591, 'longitude': 38.7969},
    {'name': 'Kocaeli', 'latitude': 40.8533, 'longitude': 29.8815},
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Tarih picker göster
  Future<void> _showDatePicker() async {
    try {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: _selectedDate,
        firstDate: DateTime.now().subtract(const Duration(days: 365)),
        lastDate: DateTime.now().add(const Duration(days: 365)),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF2C3E50),
                onPrimary: Colors.white,
                surface: Colors.white,
                onSurface: Color(0xFF2C3E50),
              ),
            ),
            child: child!,
          );
        },
      );

      if (picked != null && picked != _selectedDate && mounted) {
        setState(() {
          _selectedDate = picked;
        });
        // Tarih değiştiğinde hava durumu verilerini yeniden yükle
        _loadCurrentWeather();
      }
    } catch (e) {
      _showErrorDialog('Tarih seçimi sırasında hata oluştu: $e');
    }
  }

  // Hava durumu yükleme (Demo veriler)
  Future<void> _loadCurrentWeather() async {
    setState(() {
      _isLoadingWeather = true;
    });

    // Demo için 2 saniye bekle
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // Rastgele demo hava durumu verileri
    final random = DateTime.now().millisecondsSinceEpoch % 5;
    Map<String, dynamic> demoWeatherData;

    switch (random) {
      case 0: // Çok sıcak
        demoWeatherData = {
          'temperature': 38.0,
          'humidity': 45,
          'windSpeed': 8.0,
          'precipitation': 0.0,
          'condition': 'Aşırı Sıcak',
          'description': 'Dikkat dondurman eriyebilir',
          'suggestion': 'Öneri: açık renkli kıyafetler giyebilirsin',
        };
        break;
      case 1: // Çok soğuk
        demoWeatherData = {
          'temperature': -8.0,
          'humidity': 60,
          'windSpeed': 12.0,
          'precipitation': 0.0,
          'condition': 'Aşırı Soğuk',
          'description': 'Buz devrinde sıradan bir gün',
          'suggestion': 'Öneri: montunu unutma',
        };
        break;
      case 2: // Çok rüzgarlı
        demoWeatherData = {
          'temperature': 18.0,
          'humidity': 55,
          'windSpeed': 18.0,
          'precipitation': 0.0,
          'condition': 'Çok Rüzgarlı',
          'description': 'Uçurtma uçurmaya ne dersin',
          'suggestion': 'Öneri: ince bir hırka alabilirsin',
        };
        break;
      case 3: // Çok ıslak
        demoWeatherData = {
          'temperature': 15.0,
          'humidity': 85,
          'windSpeed': 6.0,
          'precipitation': 7.5,
          'condition': 'Çok Islak',
          'description': ' Bulutlar ağlıyor',
          'suggestion': 'Öneri: şemsiyeni unutma',
        };
        break;
      case 4: // Çok nemli
        demoWeatherData = {
          'temperature': 28.0,
          'humidity': 85,
          'windSpeed': 3.0,
          'precipitation': 0.0,
          'condition': 'Çok rahatsız edici',
          'description': 'Dışarısı sauna gibi',
          'suggestion': 'Öneri: denize girmek için bir fırsat',
        };
        break;
      default:
        demoWeatherData = {
          'temperature': 22.0,
          'humidity': 65,
          'windSpeed': 10.0,
          'precipitation': 0.0,
          'condition': 'Normal',
          'description': 'Güzel bir gün',
          'suggestion': 'Dışarıda vakit geçirebilirsin',
        };
    }

    setState(() {
      currentWeatherData = demoWeatherData;
      _isLoadingWeather = false;
    });
  }

  // Hata dialog göster
  void _showErrorDialog(String error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hata'),
        content: Text(error),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  // Loading widget'ı
  Widget _buildLoadingWidget() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2C3E50)),
          ),
          SizedBox(height: 16),
          Text(
            'Hava durumu verileri yükleniyor...',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF2C3E50),
            ),
          ),
        ],
      ),
    );
  }

  // Hava durumu detay kartları
  Widget _buildWeatherDetailCards() {
    if (currentWeatherData == null || _isLoadingWeather) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildDetailCard(
                icon: Icons.thermostat,
                title: 'Sıcaklık',
                value: '${currentWeatherData!['temperature'].toStringAsFixed(0)}°C',
                color: Colors.orange,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDetailCard(
                icon: Icons.water_drop,
                title: 'Nem',
                value: '%${currentWeatherData!['humidity']}',
                color: Colors.cyan,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildDetailCard(
                icon: Icons.air,
                title: 'Rüzgar',
                value: '${currentWeatherData!['windSpeed'].toStringAsFixed(0)} km/h',
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDetailCard(
                icon: Icons.grain,
                title: 'Yağış',
                value: currentWeatherData!['precipitation'] != null
                    ? '${currentWeatherData!['precipitation'].toStringAsFixed(1)} mm'
                    : '--',
                color: Colors.indigo,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      color: Colors.white.withOpacity(0.9),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                color: color.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // API'den gelen veri varsa onu kullan
    Map<String, String> currentMessage;

    if (currentWeatherData != null && !_isLoadingWeather) {
      // Hava durumuna göre emoji seç
      String emoji = '☀️';
      if (currentWeatherData!['condition'] == 'Aşırı Sıcak')
        emoji = '🔥';
      else if (currentWeatherData!['condition'] == 'Aşırı Soğuk')
        emoji = '❄️';
      else if (currentWeatherData!['condition'] == 'Çok Rüzgarlı')
        emoji = '💨';
      else if (currentWeatherData!['condition'] == 'Çok Islak')
        emoji = '🌧️';
      else if (currentWeatherData!['condition'] == 'Çok Nemli') emoji = '💧';

      currentMessage = {
        'title': '${currentWeatherData!['condition']} - ${currentWeatherData!['temperature']}°C',
        'message': '${currentWeatherData!['description']}',
        'icon': emoji,
        'suggestion': currentWeatherData!['suggestion'] ?? 'Demo veriler gösteriliyor',
      };
    } else {
      currentMessage = {
        'title': 'Şehir Seçin',
        'message': 'Hava durumu bilgilerini görmek için önce bir şehir seçin.',
        'icon': '🌍',
        'suggestion': 'Yukarıdaki dropdown menüden şehir seçebilirsiniz',
      };
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ROTAX - Hava Durumu',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF2C3E50),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2C3E50),
              Color(0xFF34495E),
              Color(0xFF87CEEB),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Tarih seçimi (üst kısım)
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  color: Colors.white.withOpacity(0.9),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today, color: Color(0xFF2C3E50), size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          'Tarih:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2C3E50),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: InkWell(
                            onTap: _showDatePicker,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey[300]!),
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey[50],
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    '${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}/${_selectedDate.year}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Color(0xFF2C3E50),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const Spacer(),
                                  const Icon(Icons.arrow_drop_down, color: Color(0xFF7F8C8D), size: 20),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Şehir seçimi
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.white.withOpacity(0.9),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        const Icon(Icons.location_city, color: Color(0xFF2C3E50), size: 18),
                        const SizedBox(width: 8),
                        const Text(
                          'Şehir:',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF2C3E50),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButton<String>(
                            value: _selectedCity,
                            isExpanded: true,
                            underline: Container(),
                            items: _cities.map((city) {
                              return DropdownMenuItem<String>(
                                value: city['name'],
                                child: Text(
                                  city['name'],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF2C3E50),
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  _selectedCity = newValue;
                                });
                                _loadCurrentWeather();
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Hava Durumu Detay Kartları
                _buildWeatherDetailCards(),

                const SizedBox(height: 20),

                // Ana içerik alanı
                Expanded(
                  child: Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: Colors.white.withOpacity(0.9),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: _isLoadingWeather
                          ? _buildLoadingWidget()
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Harita butonu (konum seçilmemişse)
                                if (currentWeatherData == null) ...[
                                  FadeTransition(
                                    opacity: _fadeAnimation,
                                    child: SlideTransition(
                                      position: _slideAnimation,
                                      child: Column(
                                        children: [
                                          Container(
                                            width: 120,
                                            height: 120,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF2C3E50).withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(60),
                                              border: Border.all(
                                                color: const Color(0xFF2C3E50),
                                                width: 3,
                                              ),
                                            ),
                                            child: const Icon(
                                              Icons.map,
                                              size: 60,
                                              color: Color(0xFF2C3E50),
                                            ),
                                          ),
                                          const SizedBox(height: 20),
                                          const Text(
                                            '🌍',
                                            style: TextStyle(fontSize: 80),
                                          ),
                                          const SizedBox(height: 20),
                                          Text(
                                            currentMessage['title']!,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 30,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF2C3E50),
                                            ),
                                          ),
                                          const SizedBox(height: 15),
                                          Text(
                                            currentMessage['message']!,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              color: Color(0xFF34495E),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ] else ...[
                                  // Hava durumu mesajı (konum seçilmişse)
                                  FadeTransition(
                                    opacity: _fadeAnimation,
                                    child: SlideTransition(
                                      position: _slideAnimation,
                                      child: Text(
                                        currentMessage['icon']!,
                                        style: const TextStyle(fontSize: 80),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  FadeTransition(
                                    opacity: _fadeAnimation,
                                    child: SlideTransition(
                                      position: _slideAnimation,
                                      child: Text(
                                        currentMessage['title']!,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF2C3E50),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  FadeTransition(
                                    opacity: _fadeAnimation,
                                    child: SlideTransition(
                                      position: _slideAnimation,
                                      child: Text(
                                        currentMessage['message']!,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          color: Color(0xFF34495E),
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (currentMessage['suggestion'] != null) ...[
                                    const SizedBox(height: 10),
                                    FadeTransition(
                                      opacity: _fadeAnimation,
                                      child: SlideTransition(
                                        position: _slideAnimation,
                                        child: Text(
                                          currentMessage['suggestion']!,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey[600],
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ],
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Alt butonlar
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _loadCurrentWeather,
                        icon: const Icon(Icons.refresh, size: 18),
                        label: const Text('Yenile'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2C3E50),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
