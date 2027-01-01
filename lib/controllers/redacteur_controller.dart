import 'package:cloud_firestore/cloud_firestore.dart';

/// Contrôleur : SEULE classe qui parle à Firestore.
/// Les vues appellent ces méthodes et ne touchent jamais à la base.
class RedacteurController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// READ : flux temps réel de la collection "redacteurs".
  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection('redacteurs').snapshots();

  /// CREATE : ajoute un document (ID généré par Firestore).
  Future<void> ajouterRedacteur(String nom, String specialite) async {
    await _firestore.collection('redacteurs').add({
      'nom': nom,
      'specialite': specialite,
    });
  }

  /// UPDATE : modifie le document ciblé.
  Future<void> modifierRedacteur(
    String id,
    String nom,
    String specialite,
  ) async {
    await _firestore.collection('redacteurs').doc(id).update({
      'nom': nom,
      'specialite': specialite,
    });
  }

  /// DELETE : supprime le document correspondant à l'id.
  Future<void> supprimerRedacteur(String id) async {
    await _firestore.collection('redacteurs').doc(id).delete();
  }
}
