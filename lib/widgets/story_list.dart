// lib/widgets/story_list.dart
import 'package:flutter/material.dart';
import 'story_avatar.dart';

class StoryList extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final void Function(int) onAvatarTap;

  const StoryList({required this.items, required this.onAvatarTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (ctx, i) {
          final paths = (items[i]['imagePaths'] as List<String>?) ?? [];
          final imagePath = paths.isNotEmpty ? paths.first : '';
          return StoryAvatar(
            imagePath: imagePath,
            label: items[i]['author'] ?? 'Story ${i + 1}',
            onTap: () => onAvatarTap(i),
          );
        },
      ),
    );
  }
}
