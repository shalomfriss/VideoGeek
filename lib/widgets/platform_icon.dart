import 'package:flutter/material.dart';
import '../models/video_bookmark.dart';

class PlatformIcon extends StatelessWidget {
  final Platform platform;
  final double size;

  const PlatformIcon({
    super.key,
    required this.platform,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _getPlatformColor(platform),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Icon(
          _getPlatformIcon(platform),
          color: Colors.white,
          size: size * 0.6,
        ),
      ),
    );
  }

  Color _getPlatformColor(Platform platform) {
    switch (platform) {
      case Platform.youtube:
        return const Color(0xFFFF0000);
      case Platform.instagram:
        return const Color(0xFFE4405F);
      case Platform.tiktok:
        return Colors.black;
      case Platform.facebook:
        return const Color(0xFF1877F2);
    }
  }

  IconData _getPlatformIcon(Platform platform) {
    switch (platform) {
      case Platform.youtube:
        return Icons.play_circle_outline;
      case Platform.instagram:
        return Icons.camera_alt;
      case Platform.tiktok:
        return Icons.music_note;
      case Platform.facebook:
        return Icons.facebook;
    }
  }
}
