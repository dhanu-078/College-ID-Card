import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() {
  runApp(const IdCardApp());
}

class IdCardApp extends StatelessWidget {
  const IdCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nitte ID Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF0A12B)),
        useMaterial3: true,
      ),
      home: const IdCardScreen(),
    );
  }
}

class IdCardScreen extends StatefulWidget {
  const IdCardScreen({super.key});

  @override
  State<IdCardScreen> createState() => _IdCardScreenState();
}

class _IdCardScreenState extends State<IdCardScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleCard() {
    if (_controller.isAnimating) return;
    if (_controller.value >= 0.5) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Center(
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling,
          ),
          child: GestureDetector(
            onTap: _toggleCard,
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                final angle = _animation.value * math.pi;
                final isBack = angle > math.pi / 2;

                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0015)
                    ..rotateY(angle),
                  child: isBack
                      ? Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()..rotateY(math.pi),
                          child: const _IdCardBack(),
                        )
                      : const _IdCardFront(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _IdCardShell extends StatelessWidget {
  const _IdCardShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 340,
        height: 520,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: child,
        ),
      ),
    );
  }
}

class _IdCardFront extends StatelessWidget {
  const _IdCardFront();

  @override
  Widget build(BuildContext context) {
    return _IdCardShell(
        child: Column(
          children: [
            _FrontHeader(),
            _FrontBody(),
            _FrontFooter(),
          ],
        ),
      );
  }
}

class _FrontHeader extends StatelessWidget {
  const _FrontHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: const Color(0xFFF0A12B),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: const Color(0xFF0B4D8C),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Center(
              child: Text(
                'N',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'NITTE',
                  style: TextStyle(
                    color: Color(0xFF0B4D8C),
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    letterSpacing: 1.0,
                  ),
                ),
                Text(
                  'Deemed to be University',
                  style: TextStyle(
                    color: Color(0xFF0B4D8C),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'NMAM INSTITUTE\nOF TECHNOLOGY',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Color(0xFF1B2A41),
              fontWeight: FontWeight.bold,
              fontSize: 14,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _FrontBody extends StatelessWidget {
  const _FrontBody();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Container(
              height: 145,
              width: 115,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF2E5FA5), width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                'assets/profile.jpg',
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'DHANANJAYA K',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Color(0xFF1B2A41),
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 12),
            const _InfoRow(label: 'College', value: 'NMAMIT'),
            const _InfoRow(label: 'Course', value: 'MCA'),
            const _InfoRow(label: 'USN', value: 'NNM24MC042'),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF1B2A41),
              ),
            ),
          ),
          const Text(':', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FrontFooter extends StatelessWidget {
  const _FrontFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/signature.png',
                          height: 18,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Principal',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 130,
                  child: _Barcode(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          const Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: 130,
              child: Text(
                'NNM24MC042',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, letterSpacing: 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Barcode extends StatelessWidget {
  const _Barcode();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BarcodePainter(),
      child: const SizedBox(height: 34),
    );
  }
}

class _BarcodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black;
    const pattern = [2, 1, 1, 3, 1, 2, 1, 2, 3, 1, 1, 2];
    double x = 0;
    for (var i = 0; i < 50; i++) {
      final width = pattern[i % pattern.length].toDouble();
      canvas.drawRect(Rect.fromLTWH(x, 0, width, size.height), paint);
      x += width + 1;
      if (x >= size.width) break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _IdCardBack extends StatelessWidget {
  const _IdCardBack();

  @override
  Widget build(BuildContext context) {
    return const _IdCardShell(
      child: Column(
        children: [
          _BackHeader(),
          _BackBody(),
          _BackFooter(),
        ],
      ),
    );
  }
}

class _BackHeader extends StatelessWidget {
  const _BackHeader();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(height: 8);
  }
}

class _BackBody extends StatelessWidget {
  const _BackBody();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            _BackInfoRow(label: 'Year of Adm.', value: '2024-2025'),
            _BackInfoRow(label: 'Date of Birth', value: '23.02.2004'),
            _BackInfoRow(label: 'Blood Group', value: 'O-VE'),
            SizedBox(height: 10),
            Text(
              'Address',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'KILARI HOUSE\nBALEPUNI POST 574153\nBANTWALA\nKARNATAKA',
              style: TextStyle(
                fontSize: 13,
                height: 1.35,
                fontWeight: FontWeight.w700,
              ),
            ),
            Spacer(),
            Text(
              'If found, please return to:',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackInfoRow extends StatelessWidget {
  const _BackInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const Text(':', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackFooter extends StatelessWidget {
  const _BackFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      color: const Color(0xFFF0A12B),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFF0B4D8C),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Text(
                    'N',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 21,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'NMAM INSTITUTE\nOF TECHNOLOGY',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  color: Color(0xFF1B2A41),
                  height: 1.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Off-Campus Centre of Nitte (DU)',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Nitte - 574 110, Karkala Taluk\nUdupi District, Karnataka, India',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, height: 1.3, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          const Text(
            'T : +91 8258 281 263 | 281 264\nW : nmamit.nitte.edu.in',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, height: 1.3, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
