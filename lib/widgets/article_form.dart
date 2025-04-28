import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ArticleForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final TextEditingController subtitleController;
  final XFile? pickedImage;
  final VoidCallback onPickImage;
  final void Function(String, String, String?) onPublish;

  const ArticleForm({
    required this.formKey,
    required this.titleController,
    required this.subtitleController,
    required this.pickedImage,
    required this.onPickImage,
    required this.onPublish,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: ListView(
          children: [
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Título',
                filled: true,
                fillColor: scheme.surfaceVariant,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Insira o título.' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: subtitleController,
              decoration: InputDecoration(
                labelText: 'Subtítulo',
                filled: true,
                fillColor: scheme.surfaceVariant,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Insira o subtítulo.' : null,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: scheme.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              onPressed: onPickImage,
              icon: const Icon(Icons.image),
              label: const Text('Selecionar Imagem'),
            ),
            if (pickedImage != null) ...[
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(File(pickedImage!.path), height: 180, width: double.infinity, fit: BoxFit.cover),
              ),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: scheme.secondary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), padding: const EdgeInsets.symmetric(vertical: 16)),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  onPublish(titleController.text, subtitleController.text, pickedImage?.path);
                  titleController.clear();
                  subtitleController.clear();
                }
              },
              child: const Text('Publicar'),
            ),
          ],
        ),
      ),
    );
  }
}
