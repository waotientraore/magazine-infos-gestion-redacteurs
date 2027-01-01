import 'package:flutter/material.dart';

/// Trois icônes avec étiquette : TEL, MAIL, PARTAGE.
class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  @override
  Widget build(BuildContext context) {
    final couleur = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _ColonneIcone(icone: Icons.call, etiquette: 'TEL', couleur: couleur),
        _ColonneIcone(icone: Icons.mail, etiquette: 'MAIL', couleur: couleur),
        _ColonneIcone(
          icone: Icons.share,
          etiquette: 'PARTAGE',
          couleur: couleur,
        ),
      ],
    );
  }
}

class _ColonneIcone extends StatelessWidget {
  final IconData icone;
  final String etiquette;
  final Color couleur;

  const _ColonneIcone({
    required this.icone,
    required this.etiquette,
    required this.couleur,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icone, color: couleur),
        const SizedBox(height: 4),
        Text(etiquette, style: TextStyle(fontSize: 11, color: couleur)),
      ],
    );
  }
}
