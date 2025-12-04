import 'video_bookmark.dart';

class PlatformAuth {
  final Platform platform;
  final bool isAuthenticated;
  final String? accessToken;
  final DateTime? expiresAt;

  PlatformAuth({
    required this.platform,
    this.isAuthenticated = false,
    this.accessToken,
    this.expiresAt,
  });

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  Map<String, dynamic> toJson() => {
        'platform': platform.name,
        'isAuthenticated': isAuthenticated,
        'accessToken': accessToken,
        'expiresAt': expiresAt?.toIso8601String(),
      };

  factory PlatformAuth.fromJson(Map<String, dynamic> json) => PlatformAuth(
        platform: Platform.values.firstWhere((e) => e.name == json['platform']),
        isAuthenticated: json['isAuthenticated'] ?? false,
        accessToken: json['accessToken'],
        expiresAt:
            json['expiresAt'] != null ? DateTime.parse(json['expiresAt']) : null,
      );
}
