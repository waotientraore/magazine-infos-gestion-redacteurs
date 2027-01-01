import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'views/page_accueil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase doit être initialisé AVANT runApp (lit google-services.json).
  await Firebase.initializeApp();
  runApp(const MonApplication());
}

// Widget racine de l'application (StatelessWidget : aucun état interne).
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFE03E8C),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE03E8C),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: PageAccueil(),
    );
  }
}
