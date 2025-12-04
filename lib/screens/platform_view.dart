import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../models/video_bookmark.dart';
import '../widgets/platform_icon.dart';
import '../widgets/video_card.dart';

class PlatformView extends StatelessWidget {
  const PlatformView({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final bookmarksByPlatform = appState.bookmarksByPlatform;

    return ListView.builder(
      itemCount: Platform.values.length,
      itemBuilder: (context, index) {
        final platform = Platform.values[index];
        final bookmarks = bookmarksByPlatform[platform] ?? [];

        if (bookmarks.isEmpty) {
          return const SizedBox.shrink();
        }

        final categoriesInPlatform = <String>{};
        for (final bookmark in bookmarks) {
          categoriesInPlatform.addAll(bookmark.categories);
        }

        return ExpansionTile(
          leading: PlatformIcon(platform: platform, size: 40),
          title: Text(
            _getPlatformName(platform),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          subtitle: Text('${bookmarks.length} videos'),
          initiallyExpanded: index == 0,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 4.0,
                    ),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: categoriesInPlatform.map((category) {
                        final count = bookmarks
                            .where((b) => b.categories.contains(category))
                            .length;
                        return Chip(
                          label: Text('$category ($count)'),
                        );
                      }).toList(),
                    ),
                  ),
                  const Divider(),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 400,
                      childAspectRatio: 0.85,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: bookmarks.length,
                    itemBuilder: (context, bookmarkIndex) {
                      return VideoCard(
                        bookmark: bookmarks[bookmarkIndex],
                        showPlatformIcon: false,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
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
}
