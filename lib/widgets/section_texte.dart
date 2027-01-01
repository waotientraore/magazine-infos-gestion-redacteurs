import 'package:flutter/material.dart';

/// Paragraphe descriptif du magazine.
class SectionTexte extends StatelessWidget {
  final String texte;

  const SectionTexte({super.key, required this.texte});

  @override
  Widget build(BuildContext context) {
    return Text(
      texte,
      textAlign: TextAlign.justify,
      style: const TextStyle(fontSize: 12, height: 1.4),
    );
  }
}
