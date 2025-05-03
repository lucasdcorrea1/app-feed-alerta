// lib/main.dart

import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/app_navigation_bar.dart';
import 'services/notification_service.dart';
import 'widgets/drawer_item.dart';
import 'screens/user_page.dart';
import 'screens/article_feed.dart';
import 'screens/about_page.dart';
import 'screens/trade_signals_screen.dart';
import 'screens/article_form.dart';
import 'package:image_picker/image_picker.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trade News',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selected = 0;
  final List<Map<String, dynamic>> _arts = [];

  // Form parameters
  final _formKey = GlobalKey<FormState>();
  final _tCtrl = TextEditingController();
  final _sCtrl = TextEditingController();
  final _picker = ImagePicker();
  List<XFile>? _imgs;

  @override
  void dispose() {
    _tCtrl.dispose();
    _sCtrl.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final images = await _picker.pickMultiImage(imageQuality: 75);
    if (images != null && images.isNotEmpty) {
      setState(() => _imgs = images);
    }
  }

  void _publish(String t, String s, List<String>? paths) {
    setState(() {
      _arts.insert(0, {
        'title': t,
        'subtitle': s,
        'imagePaths': paths ?? [],
        'likes': 0,
        'comments': <String>[],
      });
      NotificationService.show(_arts.length - 1, t, s);
      // reset form
      _tCtrl.clear();
      _sCtrl.clear();
      _imgs = null;
      _selected = 0; // back to feed
    });
  }

  void _onNavChange(int index) {
    setState(() {
      _selected = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        title: const Text('Trade News'),
        backgroundColor: c.surface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UserPage()),
            ),
          )
        ],
      ),
      drawer: Drawer(
        backgroundColor: c.surface,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: c.primary),
              child: const Text(
                'Menu',
                style: TextStyle(color: Colors.black, fontSize: 24),
              ),
            ),
            DrawerItem(
              icon: Icons.rss_feed,
              label: 'Feed',
              selected: _selected == 0,
              onTap: () => _onNavChange(0),
            ),
            DrawerItem(
              icon: Icons.trending_up,
              label: 'Sinais',
              selected: _selected == 1,
              onTap: () => _onNavChange(1),
            ),
            DrawerItem(
              icon: Icons.summarize,
              label: 'Resumo',
              selected: _selected == 2,
              onTap: () => _onNavChange(2),
            ),
            DrawerItem(
              icon: Icons.create,
              label: 'Publicar',
              selected: _selected == 3,
              onTap: () => _onNavChange(3),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 16),
        child: _buildBody(),
      ),
      bottomNavigationBar: AppNavigationBar(
        selectedIndex: _selected,
        onChange: _onNavChange,
      ),
    );
  }

  Widget _buildBody() {
    switch (_selected) {
      case 1:
        return const TradeSignalsScreen();
      case 2:
        return const AboutPage();
      case 3:
        return ArticleForm(
          formKey: _formKey,
          titleController: _tCtrl,
          subtitleController: _sCtrl,
          pickedImages: _imgs,
          onPickImages: _pick,
          onPublish: _publish,
        );
      default:
        return ArticleFeed(articles: _arts);
    }
  }
}
