// lib/screens/article_feed.dart
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';
import '../widgets/story_list.dart';
import '../widgets/story_dialog.dart';
import '../widgets/article_card.dart';
import '../widgets/article_detail_sheet.dart';

class ArticleFeed extends StatefulWidget {
  final List<Map<String, dynamic>> articles;
  const ArticleFeed({required this.articles, Key? key}) : super(key: key);

  @override
  State<ArticleFeed> createState() => _ArticleFeedState();
}

class _ArticleFeedState extends State<ArticleFeed> {
  late List<Map<String, dynamic>> _items;
  final Map<int, PageController> _pageControllers = {};
  final Map<int, Timer> _timers = {};

  @override
  void initState() {
    super.initState();
    _items = widget.articles.map((a) {
      final copy = Map<String, dynamic>.from(a);
      copy['date'] = copy['date'] is DateTime ? copy['date'] : DateTime.now();
      copy['comments'] = List<String>.from(copy['comments'] ?? []);
      copy['likes'] = copy['likes'] ?? 0;
      copy['author'] = copy['author'] ?? 'Autor Desconhecido';
      return copy;
    }).toList();
  }

  @override
  void dispose() {
    _timers.values.forEach((t) => t.cancel());
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _items = List.from(_items.reversed));
  }

  List<String> _safeCast(dynamic v) => v is List ? v.whereType<String>().toList() : [];

  void _startAutoScroll(int idx, int len) {
    final ctrl = _pageControllers[idx];
    if (ctrl == null) return;
    _timers[idx]?.cancel();
    _timers[idx] = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!ctrl.hasClients) return;
      final next = ((ctrl.page ?? 0).round() + 1) % len;
      ctrl.animateToPage(next, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    });
  }

  void _openStory(int start) {
    showDialog(context: context, builder: (_) => StoryDialog(items: _items, startIndex: start));
  }

  void _openDetail(int index) {
    final article = _items[index];
    final images = _safeCast(article['imagePaths']);
    if (!_pageControllers.containsKey(index)) {
      _pageControllers[index] = PageController();
      if (images.length > 1) _startAutoScroll(index, images.length);
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ArticleDetailSheet(article: article, pageController: _pageControllers[index]!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _items.length + 1,
        itemBuilder: (ctx, idx) {
          if (idx == 0) return StoryList(items: _items, onAvatarTap: _openStory);
          final i = idx - 1;
          return ArticleCard(article: _items[i], onTap: () => _openDetail(i));
        },
      ),
    );
  }
}
