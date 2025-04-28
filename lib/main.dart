import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'services/notification_service.dart';
import 'widgets/article_card.dart';
import 'widgets/article_form.dart';
import 'widgets/drawer_item.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const NewsApp());
}

/// App de Notícias com Notificações
class NewsApp extends StatelessWidget {
  const NewsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NewsNotifier',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        // Botões elevados mais vibrantes
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purpleAccent,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 4,
          ),
        ),
        // Botões de texto com destaque
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.purpleAccent,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

/// Página principal com feed e formulário
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _subtitleController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  XFile? _pickedImage;

  // Lista de artigos
  List<Map<String, dynamic>> _articles = [];

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );
    if (image != null) {
      setState(() => _pickedImage = image);
    }
  }

  void _onItemTapped(int idx) {
    setState(() => _selectedIndex = idx);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('NewsNotifier'),
        backgroundColor: scheme.primary,
      ),
      drawer: Drawer(
        backgroundColor: scheme.primaryContainer,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: scheme.primary),
              child: const Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            DrawerItem(
              icon: Icons.rss_feed,
              label: 'Feed',
              selected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0),
            ),
            DrawerItem(
              icon: Icons.publish,
              label: 'Publicar',
              selected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1),
            ),
          ],
        ),
      ),
      body: _buildBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.rss_feed), label: 'Feed'),
          NavigationDestination(icon: Icon(Icons.publish), label: 'Publicar'),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 1:
        return ArticleForm(
          formKey: _formKey,
          titleController: _titleController,
          subtitleController: _subtitleController,
          pickedImage: _pickedImage,
          onPickImage: _pickImage,
          onPublish: (t, s, img) {
            setState(() {
              _articles.insert(0, {'title': t, 'subtitle': s, 'imagePath': img});
              NotificationService.show(_articles.length - 1, t, s);
              _titleController.clear();
              _subtitleController.clear();
              _pickedImage = null;
              _selectedIndex = 0;
            });
          },
        );
      default:
        return ListView.builder(
          itemCount: _articles.length,
          itemBuilder: (context, index) {
            final art = _articles[index];
            return ArticleCard(
              title: art['title'],
              subtitle: art['subtitle'],
              imagePath: art['imagePath'],
              id: index,
            );
          },
        );
    }
  }
}
