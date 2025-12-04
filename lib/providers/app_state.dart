import 'package:flutter/foundation.dart';
import '../models/video_bookmark.dart';
import '../models/platform_auth.dart';
import '../services/auth_service.dart';
import '../services/video_service.dart';

enum ViewMode { byCategory, byPlatform }

class AppState extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final VideoService _videoService = VideoService();

  List<VideoBookmark> _bookmarks = [];
  Map<Platform, PlatformAuth> _auths = {};
  ViewMode _viewMode = ViewMode.byCategory;
  bool _isLoading = false;

  List<VideoBookmark> get bookmarks => _bookmarks;
  Map<Platform, PlatformAuth> get auths => _auths;
  ViewMode get viewMode => _viewMode;
  bool get isLoading => _isLoading;

  AppState() {
    _initialize();
  }

  Future<void> _initialize() async {
    _isLoading = true;
    notifyListeners();

    _auths = await _authService.getAllAuths();
    _bookmarks = await _videoService.getBookmarks();

    _isLoading = false;
    notifyListeners();
  }

  void setViewMode(ViewMode mode) {
    _viewMode = mode;
    notifyListeners();
  }

  Future<void> authenticate(Platform platform, String accessToken) async {
    final auth = PlatformAuth(
      platform: platform,
      isAuthenticated: true,
      accessToken: accessToken,
      expiresAt: DateTime.now().add(const Duration(days: 30)),
    );
    await _authService.saveAuth(auth);
    _auths[platform] = auth;
    notifyListeners();
  }

  Future<void> logout(Platform platform) async {
    await _authService.logout(platform);
    _auths[platform] = PlatformAuth(platform: platform);
    notifyListeners();
  }

  Future<void> syncPlatform(Platform platform) async {
    final auth = _auths[platform];
    if (auth == null || !auth.isAuthenticated) return;

    _isLoading = true;
    notifyListeners();

    try {
      final newBookmarks = await _videoService.fetchBookmarksFromPlatform(
        platform,
        auth.accessToken,
      );
      
      for (final bookmark in newBookmarks) {
        if (!_bookmarks.any((b) => b.id == bookmark.id)) {
          _bookmarks.add(bookmark);
        }
      }
      
      await _videoService.saveBookmarks(_bookmarks);
    } catch (e) {
      debugPrint('Error syncing platform: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> syncAllPlatforms() async {
    for (final platform in Platform.values) {
      await syncPlatform(platform);
    }
  }

  Map<String, List<VideoBookmark>> get bookmarksByCategory {
    return _videoService.groupByCategory(_bookmarks);
  }

  Map<Platform, List<VideoBookmark>> get bookmarksByPlatform {
    return _videoService.groupByPlatform(_bookmarks);
  }

  Set<String> get allCategories {
    return _videoService.getAllCategories(_bookmarks);
  }
}
