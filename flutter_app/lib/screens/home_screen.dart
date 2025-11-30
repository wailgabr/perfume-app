import 'package:flutter/material.dart';
import '../widgets/background_video.dart';
import '../widgets/particles.dart';
import '../widgets/orb_scene.dart';
import '../widgets/overlays.dart';
import '../services/audio_service.dart';
import '../services/update_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AudioService _audioService = AudioService();
  String? _activeOverlay; // 'story', 'ritual', 'world', etc.

  @override
  void initState() {
    super.initState();
    _initAudio();
    _checkForUpdates();
  }

  Future<void> _initAudio() async {
    await _audioService.init();
    _audioService.playMusic();
  }

  Future<void> _checkForUpdates() async {
    // الانتظار قليلاً حتى يتم بناء الواجهة
    await Future.delayed(const Duration(seconds: 2));

    final updateInfo = await UpdateService.checkForUpdate();

    if (updateInfo != null && updateInfo['hasUpdate'] == true && mounted) {
      _showUpdateDialog(updateInfo);
    }
  }

  void _showUpdateDialog(Map<String, dynamic> updateInfo) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: const Color(0xFF1A1A2E).withOpacity(0.95),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFD4AF37), width: 2),
          ),
          title: const Row(
            children: [
              Icon(Icons.system_update, color: Color(0xFFD4AF37), size: 28),
              SizedBox(width: 10),
              Text(
                'تحديث متاح',
                style: TextStyle(
                  fontFamily: 'Amiri',
                  color: Color(0xFFD4AF37),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الإصدار الحالي: ${updateInfo['currentVersion']}',
                style: const TextStyle(
                  fontFamily: 'Amiri',
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'الإصدار الجديد: ${updateInfo['latestVersion']}',
                style: const TextStyle(
                  fontFamily: 'Amiri',
                  color: Color(0xFF4ECDC4),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (updateInfo['releaseNotes'] != null) ...[
                const SizedBox(height: 16),
                const Text(
                  'ما الجديد:',
                  style: TextStyle(
                    fontFamily: 'Amiri',
                    color: Color(0xFFD4AF37),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  updateInfo['releaseNotes'],
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'لاحقاً',
                style: TextStyle(
                  fontFamily: 'Amiri',
                  color: Colors.white60,
                  fontSize: 16,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                UpdateService.downloadUpdate(updateInfo['downloadUrl']);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4AF37),
                foregroundColor: const Color(0xFF16213E),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text(
                'تحديث الآن',
                style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }

  void _handleOrbTap(String orbId) {
    setState(() {
      _activeOverlay = orbId;
    });
  }

  void _closeOverlay() {
    setState(() {
      _activeOverlay = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Video
          const BackgroundVideo(videoPath: 'assets/videos/فيديو 1.mp4'),

          // 2. Overlay Gradient
          Container(
            color: Colors.black.withOpacity(0.3),
          ),

          // 3. Particles
          const ParticleSystem(isSnow: false),
          const ParticleSystem(isSnow: true),

          // 4. Orbs Scene
          OrbScene(onOrbTap: _handleOrbTap),

          // 5. Overlays
          if (_activeOverlay == 'story') StoryOverlay(onClose: _closeOverlay),

          if (_activeOverlay == 'ritual') RitualOverlay(onClose: _closeOverlay),

          if (_activeOverlay == 'world' ||
              _activeOverlay == 'soul' ||
              _activeOverlay == 'aura')
            // For now, map these to a generic "World" overlay or specific ones if needed.
            // Using StoryOverlay as a placeholder for others or creating a generic one.
            // Let's create a generic "Image Overlay" inline or reuse Story for now.
            BaseOverlay(
              onClose: _closeOverlay,
              child: Column(
                children: [
                  Text(
                    _activeOverlay == 'world'
                        ? 'العالم'
                        : (_activeOverlay == 'soul' ? 'الروح' : 'الهالة'),
                    style: const TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 32,
                      color: Color(0xFFD4AF37),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Image.asset(
                    'assets/images/$_activeOverlay.jpg',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),

          if (_activeOverlay == 'store')
            BaseOverlay(
              onClose: _closeOverlay,
              child: const Text(
                'المتجر قادم قريباً',
                style: TextStyle(
                    color: Colors.white, fontSize: 24, fontFamily: 'Amiri'),
              ),
            ),
        ],
      ),
    );
  }
}
