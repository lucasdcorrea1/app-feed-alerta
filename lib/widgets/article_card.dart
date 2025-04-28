import 'dart:io';
import 'package:flutter/material.dart';
import '../services/notification_service.dart';

class ArticleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? imagePath;
  final int id;

  const ArticleCard({
    required this.title,
    required this.subtitle,
    this.imagePath,
    required this.id,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: scheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imagePath != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.file(File(imagePath!), height: 180, width: double.infinity, fit: BoxFit.cover),
            )
          else
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                color: scheme.surfaceVariant,
              ),
              child: Center(child: Icon(Icons.article, size: 72, color: scheme.onSurfaceVariant)),
            ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleLarge?.copyWith(color: scheme.onSurface)),
                const SizedBox(height: 8),
                Text(subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          ButtonBar(
            alignment: MainAxisAlignment.end,
            children: [
              TextButton(
                style: TextButton.styleFrom(foregroundColor: scheme.primary),
                onPressed: () => NotificationService.show(id, title, subtitle),
                child: const Text('Notificar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
