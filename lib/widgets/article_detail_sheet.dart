// lib/widgets/article_detail_sheet.dart
import 'package:flutter/material.dart';
import 'dart:io';

class ArticleDetailSheet extends StatefulWidget {
  final Map<String, dynamic> article;
  final PageController pageController;

  const ArticleDetailSheet({required this.article, required this.pageController, Key? key}) : super(key: key);

  @override
  _ArticleDetailSheetState createState() => _ArticleDetailSheetState();
}

class _ArticleDetailSheetState extends State<ArticleDetailSheet> {
  late List<String> comments;
  late TextEditingController commentCtrl;

  @override
  void initState() {
    super.initState();
    comments = List<String>.from(widget.article['comments'] ?? []);
    commentCtrl = TextEditingController();
  }

  @override
  void dispose() {
    commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = (widget.article['imagePaths'] as List<String>?) ?? [];
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (_, ctl) => Container(
        decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
        child: SingleChildScrollView(
          controller: ctl,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (images.isNotEmpty)
                SizedBox(
                  height: 200,
                  child: PageView.builder(
                    controller: widget.pageController,
                    itemCount: images.length,
                    itemBuilder: (_, i) => ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(images[i]), fit: BoxFit.cover)),
                  ),
                ),
              const SizedBox(height: 12),
              Text(widget.article['title'] ?? '', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(widget.article['subtitle'] ?? ''),
              const SizedBox(height: 12),
              Row(children: [Icon(Icons.favorite, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 4), Text('${widget.article['likes'] ?? 0}')]),
              const Divider(),
              const Text('Comentários', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              for (var c in comments) Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Text('• $c')),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(
                  child: TextField(
                    controller: commentCtrl,
                    decoration: InputDecoration(
                      hintText: 'Adicione um comentário...',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final txt = commentCtrl.text.trim();
                    if (txt.isNotEmpty) {
                      setState(() => comments.add(txt));
                      widget.article['comments'] = comments;
                      commentCtrl.clear();
                    }
                  },
                ),
              ]),
              const SizedBox(height: 16),
            ]),
          ),
        ),
      ),
    );
  }
}

