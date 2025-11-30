import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Orb extends StatelessWidget {
  final String? imagePath;
  final String? label;
  final double size;
  final VoidCallback onTap;
  final Duration delay;

  const Orb({
    super.key,
    this.imagePath,
    this.label,
    required this.size,
    required this.onTap,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
            BoxShadow(
              color: const Color(0xFFD4AF37).withOpacity(0.1),
              blurRadius: 30,
              spreadRadius: 0,
              blurStyle: BlurStyle.inner,
            ),
          ],
          gradient: RadialGradient(
            colors: [
              Colors.white.withOpacity(0.1),
              Colors.white.withOpacity(0.05),
            ],
            stops: const [0.0, 1.0],
          ),
        ),
        child: ClipOval(
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (imagePath != null)
                Image.asset(
                  imagePath!,
                  fit: BoxFit.cover,
                  width: size,
                  height: size,
                  opacity: const AlwaysStoppedAnimation(0.9),
                ),
              if (label != null)
                Text(
                  label!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      )
      .animate(onPlay: (controller) => controller.repeat(reverse: true))
      .scale(
        begin: const Offset(1.0, 1.0),
        end: const Offset(1.05, 1.05),
        duration: 4.seconds,
        curve: Curves.easeInOut,
        delay: delay,
      )
      .rotate(
        begin: -0.05,
        end: 0.05,
        duration: 6.seconds,
        curve: Curves.easeInOut,
        delay: delay,
      ),
    );
  }
}
