import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

/// Page d'accueil : crée le contrôleur et le passe aux pages (injection).
class PageAccueil extends StatelessWidget {
  final RedacteurController controller;

  PageAccueil({super.key, RedacteurController? controller})
    : controller = controller ?? RedacteurController();

  /// Ferme le Drawer puis ouvre la page demandée.
  void _ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Magazine Infos',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add_alt_1),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () =>
                  _ouvrir(context, AjoutRedacteurPage(controller: controller)),
            ),
            ListTile(
              leading: const Icon(Icons.groups),
              title: const Text('Informations des Rédacteurs'),
              onTap: () =>
                  _ouvrir(context, RedacteurInfoPage(controller: controller)),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/images/couverture.jpg',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 220,
                color: Colors.grey.shade300,
                child: const Icon(Icons.image_not_supported, size: 48),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionTitre(
                    titre: 'Bienvenue au Magazine Infos',
                    sousTitre:
                        'Votre magazine numérique, votre source d\'inspiration',
                  ),
                  SizedBox(height: 12),
                  SectionTexte(
                    texte:
                        'Magazine Infos est bien plus qu\'un simple magazine '
                        'd\'informations. C\'est votre passerelle vers le monde, '
                        'une source inestimable de connaissances et d\'actualités '
                        'soigneusement sélectionnées pour vous éclairer sur les '
                        'enjeux mondiaux, la culture, la science, et même le '
                        'divertissement.',
                  ),
                  SizedBox(height: 16),
                  SectionIcone(),
                  SizedBox(height: 16),
                  SectionService(
                    images: [
                      'assets/images/service1.jpg',
                      'assets/images/service2.jpg',
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
