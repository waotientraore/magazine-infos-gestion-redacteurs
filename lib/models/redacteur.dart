import 'package:cloud_firestore/cloud_firestore.dart'; // pour DocumentSnapshot

/// Modèle : un rédacteur du magazine.
/// Aucun widget, aucune navigation.
class Redacteur {
  final String id; // identifiant du document Firestore
  final String nom;
  final String specialite;

  const Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  /// Crée un Redacteur à partir d'un document Firestore.
  factory Redacteur.fromFirestore(DocumentSnapshot doc) {
    final data = (doc.data() as Map<String, dynamic>?) ?? {};
    return Redacteur(
      id: doc.id,
      nom: (data['nom'] ?? '') as String,
      specialite: (data['specialite'] ?? '') as String,
    );
  }

  /// Convertit l'objet en Map pour l'envoi à Firestore (sans l'id).
  Map<String, dynamic> toMap() {
    return {'nom': nom, 'specialite': specialite};
  }
}
