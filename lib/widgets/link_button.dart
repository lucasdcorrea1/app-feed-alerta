import 'package:flutter/material.dart';

class LinkButton extends StatelessWidget {
  final String label;
  const LinkButton({required this.label,super.key});
  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.play_circle_fill),
      label: Text(label),
      style: TextButton.styleFrom(alignment: Alignment.centerLeft),
    );
  }
}
