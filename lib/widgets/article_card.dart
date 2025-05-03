// lib/widgets/article_card.dart
import 'package:flutter/material.dart';
import 'dart:io';

class ArticleCard extends StatelessWidget {
  final Map<String, dynamic> article;
  final VoidCallback onTap;

  const ArticleCard({required this.article, required this.onTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final imgs = (article['imagePaths'] as List<String>?) ?? [];

    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (imgs.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(File(imgs.first), width: double.infinity, height: 180, fit: BoxFit.cover),
              ),
              const SizedBox(height: 12),
            ],
            Row(children: [
              CircleAvatar(
                radius: 16,
                backgroundImage: imgs.isNotEmpty ? FileImage(File(imgs.first)) : null,
                backgroundColor: scheme.surface,
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(article['author'] ?? '', style: TextStyle(fontWeight: FontWeight.bold, color: scheme.primary))),
            ]),
            const SizedBox(height: 12),
            Text(article['title'] ?? '', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: scheme.onSurface)),
            const SizedBox(height: 6),
            Text(article['subtitle'] ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: scheme.onSurface.withOpacity(0.8))),
            const SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Row(children: [
                Icon(Icons.favorite, color: scheme.primary, size: 20),
                const SizedBox(width: 4),
                Text('${article['likes'] ?? 0}', style: TextStyle(color: scheme.onSurface)),
              ]),
              Text(
                (article['date'] as DateTime).toLocal().toString().split(' ')[0],
                style: TextStyle(color: scheme.secondary, fontSize: 12),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}

