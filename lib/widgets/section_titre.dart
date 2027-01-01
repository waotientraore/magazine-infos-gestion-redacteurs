import 'package:flutter/material.dart';

/// Titre du magazine + sous-titre.
class SectionTitre extends StatelessWidget {
  final String titre;
  final String sousTitre;

  const SectionTitre({super.key, required this.titre, required this.sousTitre});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          sousTitre,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
