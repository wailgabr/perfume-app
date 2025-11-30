import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class BaseOverlay extends StatelessWidget {
  final Widget child;
  final VoidCallback onClose;

  const BaseOverlay({super.key, required this.child, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: onClose, // Close on background tap
        child: Container(
          color: Colors.black.withOpacity(0.8),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Center(
              child: GestureDetector(
                onTap: () {}, // Prevent close on content tap
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 600),
                  padding: const EdgeInsets.all(24),
                  margin: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: const Color(0xFFD4AF37).withOpacity(0.3)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          icon: const Icon(Icons.close,
                              color: Color(0xFFD4AF37), size: 30),
                          onPressed: onClose,
                        ),
                      ),
                      child,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ).animate().fadeIn(duration: 300.ms),
    );
  }
}

class StoryOverlay extends StatelessWidget {
  final VoidCallback onClose;
  const StoryOverlay({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return BaseOverlay(
      onClose: onClose,
      child: Column(
        children: [
          const Text(
            'قصة العطر',
            style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: 32,
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Image.asset('assets/images/world.jpg', width: 150, height: 150)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .boxShadow(
                begin: const BoxShadow(
                  color: Color(0x00D4AF37),
                  blurRadius: 0,
                ),
                end: const BoxShadow(
                  color: Color(0xFFD4AF37),
                  blurRadius: 20,
                ),
              ),
          const SizedBox(height: 20),
          const Text(
            'في عالم يمتزج فيه الجمال بالحواس، يولد عطرنا من أعماق الطبيعة\n'
            'حيث تتلاقى الروائح النادرة لتحكي قصة الأناقة والرقي\n\n'
            'عطرك ليس مجرد رائحة، بل هو بصمتك الخاصة',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: 18,
              color: Colors.white,
              height: 1.8,
            ),
          ),
        ],
      ),
    );
  }
}

class RitualOverlay extends StatefulWidget {
  final VoidCallback onClose;
  const RitualOverlay({super.key, required this.onClose});

  @override
  State<RitualOverlay> createState() => _RitualOverlayState();
}

class _RitualOverlayState extends State<RitualOverlay> {
  String _currentRitual = "جاري استحضار الإلهام...";

  final List<String> _rituals = [
    "رش العطر في الهواء وامشِ تحته ببطء.. اترك الرذاذ يعانقكِ كغيمة.",
    "قف أمام المرآة، انظر في عينيك، ورش العطر على منطقة القلب.",
    "الليل يحتاج لرفيق. رشة واحدة على وسادتك قبل النوم.",
    "مع قهوتك الصباحية، ضع العطر على باطن يدك.",
    "الليلة قمرية.. ينصح برش العطر على نقاط النبض.",
  ];

  @override
  void initState() {
    super.initState();
    _generateRitual();
  }

  void _generateRitual() {
    setState(() {
      _currentRitual = _rituals[DateTime.now().microsecond % _rituals.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseOverlay(
      onClose: widget.onClose,
      child: Column(
        children: [
          const Text(
            'إلهام اليوم',
            style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: 32,
              color: Color(0xFFD4AF37),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFD4AF37)),
              borderRadius: BorderRadius.circular(10),
              color: Colors.white.withOpacity(0.05),
            ),
            child: Text(
              _currentRitual,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Amiri',
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 30),
          OutlinedButton(
            onPressed: _generateRitual,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFFD4AF37)),
              foregroundColor: const Color(0xFFD4AF37),
            ),
            child: const Text('إلهام آخر'),
          ),
        ],
      ),
    );
  }
}
