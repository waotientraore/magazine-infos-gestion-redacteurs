import 'package:flutter/material.dart';

/// Vignettes des rubriques du magazine.
class SectionService extends StatelessWidget {
  final List<String> images;

  const SectionService({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: images
          .map(
            (chemin) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    chemin,
                    height: 90,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 90,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.image_not_supported),
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
