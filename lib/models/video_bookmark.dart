enum Platform { facebook, instagram, tiktok, youtube }

class VideoBookmark {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final Platform platform;
  final List<String> categories;
  final DateTime bookmarkedAt;

  VideoBookmark({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.platform,
    required this.categories,
    required this.bookmarkedAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'thumbnailUrl': thumbnailUrl,
        'videoUrl': videoUrl,
        'platform': platform.name,
        'categories': categories,
        'bookmarkedAt': bookmarkedAt.toIso8601String(),
      };

  factory VideoBookmark.fromJson(Map<String, dynamic> json) => VideoBookmark(
        id: json['id'],
        title: json['title'],
        thumbnailUrl: json['thumbnailUrl'],
        videoUrl: json['videoUrl'],
        platform: Platform.values.firstWhere((e) => e.name == json['platform']),
        categories: List<String>.from(json['categories']),
        bookmarkedAt: DateTime.parse(json['bookmarkedAt']),
      );
}
