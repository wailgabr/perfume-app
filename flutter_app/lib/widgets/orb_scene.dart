import 'package:flutter/material.dart';
import 'orb.dart';

class OrbScene extends StatelessWidget {
  final Function(String) onOrbTap;

  const OrbScene({super.key, required this.onOrbTap});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cx = size.width / 2;
    final cy = size.height / 2;

    return Stack(
      children: [
        // World Orb (Center)
        Positioned(
          left: cx - 120,
          top: cy - 120,
          child: Orb(
            imagePath: 'assets/images/world.jpg',
            size: 240,
            onTap: () => onOrbTap('world'),
          ),
        ),
        
        // Soul Orb (Top Left)
        Positioned(
          left: cx - 200,
          top: cy - 250,
          child: Orb(
            imagePath: 'assets/images/soul.jpg',
            size: 160,
            onTap: () => onOrbTap('soul'),
            delay: const Duration(milliseconds: 500),
          ),
        ),

        // Aura Orb (Top Right)
        Positioned(
          left: cx + 40,
          top: cy - 250,
          child: Orb(
            imagePath: 'assets/images/aura.jpg',
            size: 160,
            onTap: () => onOrbTap('aura'),
            delay: const Duration(milliseconds: 1000),
          ),
        ),

        // Story Orb (Bottom Left)
        Positioned(
          left: cx - 180,
          top: cy + 150,
          child: Orb(
            label: 'قصتي',
            size: 120,
            onTap: () => onOrbTap('story'),
            delay: const Duration(milliseconds: 1500),
          ),
        ),

        // Store Orb (Bottom Right)
        Positioned(
          left: cx + 60,
          top: cy + 150,
          child: Orb(
            label: 'المتجر',
            size: 120,
            onTap: () => onOrbTap('store'),
            delay: const Duration(milliseconds: 2000),
          ),
        ),

        // Ritual Orb (Bottom Center)
        Positioned(
          left: cx - 70,
          top: cy + 250,
          child: Orb(
            label: 'إلهام اليوم',
            size: 140,
            onTap: () => onOrbTap('ritual'),
            delay: const Duration(milliseconds: 2500),
          ),
        ),
      ],
    );
  }
}
