// lib/widgets/story_avatar.dart
import 'package:flutter/material.dart';
import 'dart:io';

class StoryAvatar extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onTap;

  const StoryAvatar({
    required this.imagePath,
    required this.label,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final image = imagePath.isNotEmpty ? FileImage(File(imagePath)) : null;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: scheme.surface,
            backgroundImage: image,
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 56,
            child: Text(
              label,
              style: TextStyle(color: scheme.onSurface, fontSize: 10),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
