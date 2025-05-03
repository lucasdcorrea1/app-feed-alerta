// lib/widgets/story_dialog.dart
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';

class StoryDialog extends StatefulWidget {
  final List<Map<String, dynamic>> items;
  final int startIndex;

  const StoryDialog({
    required this.items,
    required this.startIndex,
    Key? key,
  }) : super(key: key);

  @override
  State<StoryDialog> createState() => _StoryDialogState();
}

class _StoryDialogState extends State<StoryDialog> with SingleTickerProviderStateMixin {
  late int current;
  late AnimationController _progressController;

  @override
  void initState() {
    super.initState();
    current = widget.startIndex;
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..forward()
     ..addStatusListener((status) {
       if (status == AnimationStatus.completed) _goNext();
     });
  }

  void _goNext() {
    setState(() {
      current = (current + 1) % widget.items.length;
      _progressController
        ..reset()
        ..forward();
    });
  }

  void _goPrev() {
    setState(() {
      current = (current - 1 + widget.items.length) % widget.items.length;
      _progressController
        ..reset()
        ..forward();
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.items[current];
    final imgPaths = (data['imagePaths'] as List<String>?) ?? [];
    final author = (data['author'] as String?) ?? '';
    final likes = (data['likes'] as int?) ?? 0;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(8),
      child: SafeArea(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Story image
              Positioned.fill(
                child: imgPaths.isNotEmpty
                    ? Image.file(File(imgPaths.first), fit: BoxFit.cover)
                    : Container(color: Colors.black, child: const Center(child: Icon(Icons.image_not_supported, size: 80, color: Colors.white24))),
              ),
              // Gradient overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black.withOpacity(0.6), Colors.transparent, Colors.black.withOpacity(0.3)],
                    ),
                  ),
                ),
              ),
              // Top bar with progress & info
              Positioned(
                top: 0, left: 0, right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    children: [
                      Row(
                        children: List.generate(widget.items.length, (i) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: LinearProgressIndicator(
                              value: i == current ? _progressController.value : (i < current ? 1.0 : 0.0),
                              backgroundColor: Colors.white24,
                              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                              minHeight: 3,
                            ),
                          ),
                        )),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundImage: imgPaths.isNotEmpty ? FileImage(File(imgPaths.first)) : null,
                            backgroundColor: Colors.grey[700],
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              author,
                              style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Row(
                            children: [
                              const Icon(Icons.favorite, color: Colors.redAccent, size: 18),
                              const SizedBox(width: 4),
                              Text('$likes', style: const TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Navigation buttons
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                        onPressed: _goPrev,
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                        onPressed: _goNext,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
