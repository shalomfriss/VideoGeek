import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../widgets/video_card.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final bookmarksByCategory = appState.bookmarksByCategory;

    if (bookmarksByCategory.isEmpty) {
      return const Center(child: Text('No bookmarks found'));
    }

    final sortedCategories = bookmarksByCategory.keys.toList()..sort();

    return ListView.builder(
      itemCount: sortedCategories.length,
      itemBuilder: (context, index) {
        final category = sortedCategories[index];
        final bookmarks = bookmarksByCategory[category]!;

        return ExpansionTile(
          title: Text(
            category,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          subtitle: Text('${bookmarks.length} videos'),
          initiallyExpanded: index == 0,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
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
                    showPlatformIcon: true,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
