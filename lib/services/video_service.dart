import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/video_bookmark.dart';

class VideoService {
  static const String _bookmarksKey = 'video_bookmarks';

  Future<List<VideoBookmark>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? bookmarksJson = prefs.getString(_bookmarksKey);
    if (bookmarksJson == null) {
      return _getMockBookmarks();
    }
    final List<dynamic> bookmarksList = jsonDecode(bookmarksJson);
    return bookmarksList.map((json) => VideoBookmark.fromJson(json)).toList();
  }

  Future<void> saveBookmarks(List<VideoBookmark> bookmarks) async {
    final prefs = await SharedPreferences.getInstance();
    final String bookmarksJson =
        jsonEncode(bookmarks.map((b) => b.toJson()).toList());
    await prefs.setString(_bookmarksKey, bookmarksJson);
  }

  Future<void> addBookmark(VideoBookmark bookmark) async {
    final bookmarks = await getBookmarks();
    bookmarks.add(bookmark);
    await saveBookmarks(bookmarks);
  }

  Future<void> removeBookmark(String id) async {
    final bookmarks = await getBookmarks();
    bookmarks.removeWhere((b) => b.id == id);
    await saveBookmarks(bookmarks);
  }

  Future<List<VideoBookmark>> fetchBookmarksFromPlatform(Platform platform, String? accessToken) async {
    await Future.delayed(const Duration(seconds: 2));
    return _getMockBookmarksForPlatform(platform);
  }

  List<VideoBookmark> _getMockBookmarks() {
    return [
      VideoBookmark(
        id: '1',
        title: 'Amazing Cooking Tutorial',
        thumbnailUrl: 'https://via.placeholder.com/300x200/FF0000/FFFFFF?text=YouTube',
        videoUrl: 'https://youtube.com/watch?v=1',
        platform: Platform.youtube,
        categories: ['Cooking', 'Tutorial'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      VideoBookmark(
        id: '2',
        title: 'Funny Cat Video',
        thumbnailUrl: 'https://via.placeholder.com/300x200/E4405F/FFFFFF?text=Instagram',
        videoUrl: 'https://instagram.com/p/2',
        platform: Platform.instagram,
        categories: ['Pets', 'Entertainment'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      VideoBookmark(
        id: '3',
        title: 'Dance Challenge',
        thumbnailUrl: 'https://via.placeholder.com/300x200/000000/FFFFFF?text=TikTok',
        videoUrl: 'https://tiktok.com/@user/video/3',
        platform: Platform.tiktok,
        categories: ['Dance', 'Entertainment'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      VideoBookmark(
        id: '4',
        title: 'Travel Vlog - Paris',
        thumbnailUrl: 'https://via.placeholder.com/300x200/1877F2/FFFFFF?text=Facebook',
        videoUrl: 'https://facebook.com/watch?v=4',
        platform: Platform.facebook,
        categories: ['Travel', 'Vlog'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 4)),
      ),
      VideoBookmark(
        id: '5',
        title: 'Cooking Show - Italian Pasta',
        thumbnailUrl: 'https://via.placeholder.com/300x200/FF0000/FFFFFF?text=YouTube',
        videoUrl: 'https://youtube.com/watch?v=5',
        platform: Platform.youtube,
        categories: ['Cooking', 'Tutorial'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      VideoBookmark(
        id: '6',
        title: 'Workout Routine',
        thumbnailUrl: 'https://via.placeholder.com/300x200/E4405F/FFFFFF?text=Instagram',
        videoUrl: 'https://instagram.com/p/6',
        platform: Platform.instagram,
        categories: ['Fitness', 'Tutorial'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 6)),
      ),
      VideoBookmark(
        id: '7',
        title: 'Comedy Sketch',
        thumbnailUrl: 'https://via.placeholder.com/300x200/000000/FFFFFF?text=TikTok',
        videoUrl: 'https://tiktok.com/@user/video/7',
        platform: Platform.tiktok,
        categories: ['Entertainment', 'Comedy'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 7)),
      ),
      VideoBookmark(
        id: '8',
        title: 'Paris Travel Guide',
        thumbnailUrl: 'https://via.placeholder.com/300x200/1877F2/FFFFFF?text=Facebook',
        videoUrl: 'https://facebook.com/watch?v=8',
        platform: Platform.facebook,
        categories: ['Travel', 'Tutorial'],
        bookmarkedAt: DateTime.now().subtract(const Duration(days: 8)),
      ),
    ];
  }

  List<VideoBookmark> _getMockBookmarksForPlatform(Platform platform) {
    final all = _getMockBookmarks();
    return all.where((b) => b.platform == platform).toList();
  }

  Map<String, List<VideoBookmark>> groupByCategory(List<VideoBookmark> bookmarks) {
    final Map<String, List<VideoBookmark>> grouped = {};
    for (final bookmark in bookmarks) {
      for (final category in bookmark.categories) {
        if (!grouped.containsKey(category)) {
          grouped[category] = [];
        }
        if (!grouped[category]!.any((b) => b.id == bookmark.id)) {
          grouped[category]!.add(bookmark);
        }
      }
    }
    return grouped;
  }

  Map<Platform, List<VideoBookmark>> groupByPlatform(List<VideoBookmark> bookmarks) {
    final Map<Platform, List<VideoBookmark>> grouped = {};
    for (final platform in Platform.values) {
      grouped[platform] = bookmarks.where((b) => b.platform == platform).toList();
    }
    return grouped;
  }

  Set<String> getAllCategories(List<VideoBookmark> bookmarks) {
    final Set<String> categories = {};
    for (final bookmark in bookmarks) {
      categories.addAll(bookmark.categories);
    }
    return categories;
  }
}
