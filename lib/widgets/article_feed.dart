import 'package:flutter/material.dart';
import 'article_card.dart';

class ArticleFeed extends StatelessWidget {
  final List<Map<String, dynamic>> articles;
  const ArticleFeed({required this.articles, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: articles.length,
      itemBuilder: (ctx, i) {
        final a = articles[i];
        return ArticleCard(
          title: a['title'],
          subtitle: a['subtitle'],
          imagePath: a['imagePath'],
          id: i,
        );
      },
    );
  }
}
