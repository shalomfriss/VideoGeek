import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/video_bookmark.dart';
import '../widgets/login_dialog.dart';
import '../widgets/platform_icon.dart';
import 'category_view.dart';
import 'platform_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Bookmarks'),
        actions: [
          Consumer<AppState>(
            builder: (context, appState, _) {
              return SegmentedButton<ViewMode>(
                segments: const [
                  ButtonSegment(
                    value: ViewMode.byCategory,
                    label: Text('Categories'),
                    icon: Icon(Icons.category),
                  ),
                  ButtonSegment(
                    value: ViewMode.byPlatform,
                    label: Text('Platforms'),
                    icon: Icon(Icons.apps),
                  ),
                ],
                selected: {appState.viewMode},
                onSelectionChanged: (Set<ViewMode> newSelection) {
                  appState.setViewMode(newSelection.first);
                },
              );
            },
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<AppState>().syncAllPlatforms();
            },
          ),
          PopupMenuButton(
            icon: const Icon(Icons.account_circle),
            itemBuilder: (context) => [
              ...Platform.values.map((platform) {
                final appState = context.read<AppState>();
                final auth = appState.auths[platform];
                final isAuthenticated = auth?.isAuthenticated ?? false;

                return PopupMenuItem(
                  child: ListTile(
                    leading: PlatformIcon(platform: platform),
                    title: Text(_getPlatformName(platform)),
                    trailing: isAuthenticated
                        ? const Icon(Icons.check_circle, color: Colors.green)
                        : const Icon(Icons.error_outline, color: Colors.grey),
                    contentPadding: EdgeInsets.zero,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    if (isAuthenticated) {
                      _showLogoutDialog(context, platform);
                    } else {
                      _showLoginDialog(context, platform);
                    }
                  },
                );
              }),
            ],
          ),
        ],
      ),
      body: Consumer<AppState>(
        builder: (context, appState, _) {
          if (appState.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (appState.bookmarks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.video_library_outlined,
                      size: 100, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No bookmarks yet',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Connect your accounts to sync bookmarks',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => _showPlatformSelector(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Connect Account'),
                  ),
                ],
              ),
            );
          }

          return appState.viewMode == ViewMode.byCategory
              ? const CategoryView()
              : const PlatformView();
        },
      ),
    );
  }

  String _getPlatformName(Platform platform) {
    switch (platform) {
      case Platform.youtube:
        return 'YouTube';
      case Platform.instagram:
        return 'Instagram';
      case Platform.tiktok:
        return 'TikTok';
      case Platform.facebook:
        return 'Facebook';
    }
  }

  void _showPlatformSelector(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Platform'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: Platform.values.map((platform) {
            return ListTile(
              leading: PlatformIcon(platform: platform),
              title: Text(_getPlatformName(platform)),
              onTap: () {
                Navigator.pop(context);
                _showLoginDialog(context, platform);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showLoginDialog(BuildContext context, Platform platform) async {
    final accessToken = await showDialog<String>(
      context: context,
      builder: (context) => LoginDialog(platform: platform),
    );

    if (accessToken != null) {
      if (!context.mounted) return;
      
      final appState = context.read<AppState>();
      await appState.authenticate(platform, accessToken);
      await appState.syncPlatform(platform);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Connected to ${_getPlatformName(platform)}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  void _showLogoutDialog(BuildContext context, Platform platform) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Disconnect Account'),
        content: Text(
          'Are you sure you want to disconnect from ${_getPlatformName(platform)}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AppState>().logout(platform);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content:
                      Text('Disconnected from ${_getPlatformName(platform)}'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Disconnect'),
          ),
        ],
      ),
    );
  }
}
