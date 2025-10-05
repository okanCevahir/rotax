import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _rainController;
  late AnimationController _sunController;
  late AnimationController _rainbowController;

  late Animation<double> _rainAnimation;
  late Animation<double> _sunAnimation;
  late Animation<double> _rainbowAnimation;

  String _currentPhase = 'rain'; // rain, sun, rainbow
  Timer? _phaseTimer;

  @override
  void initState() {
    super.initState();

    // Yağmur animasyonu
    _rainController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _rainAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _rainController,
      curve: Curves.easeInOut,
    ));

    // Güneş animasyonu
    _sunController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _sunAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _sunController,
      curve: Curves.easeInOut,
    ));

    // Gökkuşağı animasyonu
    _rainbowController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    _rainbowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _rainbowController,
      curve: Curves.easeInOut,
    ));

    _startAnimationSequence();
  }

  void _startAnimationSequence() {
    // 1. Yağmur başla
    _rainController.forward();

    // 2. 3 saniye sonra güneş
    Timer(const Duration(seconds: 3), () {
      setState(() {
        _currentPhase = 'sun';
      });
      _sunController.forward();
    });

    // 3. 3 saniye sonra gökkuşağı
    Timer(const Duration(seconds: 6), () {
      setState(() {
        _currentPhase = 'rainbow';
      });
      _rainbowController.forward();
    });

    // 4. 3 saniye sonra ana sayfaya geç
    Timer(const Duration(seconds: 9), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _rainController.dispose();
    _sunController.dispose();
    _rainbowController.dispose();
    _phaseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _getBackgroundColors(),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ana animasyon alanı
              SizedBox(
                width: 200,
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // ROTAX logosu (her zaman görünür)
                    AnimatedBuilder(
                      animation: _rainAnimation,
                      builder: (context, child) {
                        return Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              'assets/animated/telme/logoo.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        );
                      },
                    ),

                    // Yağmur animasyonu
                    if (_currentPhase == 'rain')
                      AnimatedBuilder(
                        animation: _rainAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            size: const Size(200, 200),
                            painter: RainPainter(_rainAnimation.value),
                          );
                        },
                      ),

                    // Güneş animasyonu
                    if (_currentPhase == 'sun')
                      AnimatedBuilder(
                        animation: _sunAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            size: const Size(200, 200),
                            painter: SunPainter(_sunAnimation.value),
                          );
                        },
                      ),

                    // Gökkuşağı animasyonu
                    if (_currentPhase == 'rainbow')
                      AnimatedBuilder(
                        animation: _rainbowAnimation,
                        builder: (context, child) {
                          return CustomPaint(
                            size: const Size(200, 200),
                            painter: RainbowPainter(_rainbowAnimation.value),
                          );
                        },
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // Uygulama adı
              const Text(
                'ROTAX',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 8,
                  shadows: [
                    Shadow(
                      offset: Offset(2, 2),
                      blurRadius: 4,
                      color: Colors.black26,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Alt yazı
              Text(
                _getSubtitle(),
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                  fontWeight: FontWeight.w300,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Color> _getBackgroundColors() {
    switch (_currentPhase) {
      case 'rain':
        return [
          const Color(0xFF4A90E2),
          const Color(0xFF7BB3F0),
          const Color(0xFF9BC4F2),
        ];
      case 'sun':
        return [
          const Color(0xFF87CEEB),
          const Color(0xFFFFD700),
          const Color(0xFFFFA500),
        ];
      case 'rainbow':
        return [
          const Color(0xFFFF6B6B),
          const Color(0xFFFFE66D),
          const Color(0xFF4ECDC4),
          const Color(0xFF45B7D1),
          const Color(0xFF96CEB4),
          const Color(0xFFFECA57),
          const Color(0xFFFF9FF3),
        ];
      default:
        return [Colors.blue, Colors.lightBlue];
    }
  }

  String _getSubtitle() {
    switch (_currentPhase) {
      case 'rain':
        return 'Yağmur yağıyor...';
      case 'sun':
        return 'Güneş açıyor...';
      case 'rainbow':
        return 'Gökkuşağı çıkıyor...';
      default:
        return 'Hava Durumu Uygulaması';
    }
  }
}

// Yağmur çizen painter
class RainPainter extends CustomPainter {
  final double animationValue;

  RainPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Yağmur damlaları
    for (int i = 0; i < 20; i++) {
      final x = (i * 10.0) % size.width;
      final y = (i * 15.0 + animationValue * 200) % (size.height + 50);

      canvas.drawLine(
        Offset(x, y),
        Offset(x, y + 15),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Güneş çizen painter
class SunPainter extends CustomPainter {
  final double animationValue;

  SunPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = 40.0 * animationValue;

    // Güneş ışınları
    final rayPaint = Paint()
      ..color = Colors.yellow.withOpacity(0.8)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 12; i++) {
      final angle = (i * 30.0) * (3.14159 / 180);
      final startRadius = radius + 10;
      final endRadius = radius + 25;

      final startX = center.dx + startRadius * math.cos(angle);
      final startY = center.dy + startRadius * math.sin(angle);
      final endX = center.dx + endRadius * math.cos(angle);
      final endY = center.dy + endRadius * math.sin(angle);

      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        rayPaint,
      );
    }

    // Güneş gövdesi
    final sunPaint = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, sunPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Gökkuşağı çizen painter
class RainbowPainter extends CustomPainter {
  final double animationValue;

  RainbowPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final colors = [
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.blue,
      Colors.indigo,
      Colors.purple,
    ];

    for (int i = 0; i < colors.length; i++) {
      final paint = Paint()
        ..color = colors[i].withOpacity(0.8)
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke;

      final radius = 60.0 + (i * 8.0);
      final rect = Rect.fromCircle(center: center, radius: radius);

      // Gökkuşağı yarı çemberi
      canvas.drawArc(
        rect,
        3.14159, // 180 derece
        3.14159, // 180 derece
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
