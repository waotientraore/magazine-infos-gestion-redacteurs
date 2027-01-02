# Magazine Infos : gestion des rédacteurs

Application Flutter (Android) de gestion des rédacteurs du magazine numérique
**Magazine Infos**. Les données sont stockées dans **Firebase Cloud Firestore**
et synchronisées en temps réel. Le code suit l'architecture **MVC**.

## Fonctionnalités

- Page d'accueil du magazine avec menu latéral (Drawer)
- Ajouter un rédacteur (nom, spécialité) avec validation du formulaire
- Lister les rédacteurs en temps réel (`StreamBuilder`)
- Modifier un rédacteur (formulaire prérempli)
- Supprimer un rédacteur avec page de confirmation

## Architecture MVC

```
lib/
├── main.dart                        # Initialisation Firebase + MonApplication
├── models/
│   └── redacteur.dart               # Model : id, nom, specialite, fromFirestore(), toMap()
├── controllers/
│   └── redacteur_controller.dart    # Controller : seul accès à Firestore (CRUD)
├── views/
│   ├── page_accueil.dart
│   ├── ajout_redacteur_page.dart
│   ├── redacteur_info_page.dart
│   ├── modifier_redacteur_page.dart
│   └── supprimer_redacteur_page.dart
└── widgets/
    ├── section_titre.dart
    ├── section_texte.dart
    ├── section_icone.dart
    └── section_service.dart
```

| Couche | Rôle | Règle respectée |
|---|---|---|
| **Model** | Représente un rédacteur et le convertit depuis/vers Firestore | Aucun widget, aucune navigation |
| **Controller** | `redacteursStream`, `ajouterRedacteur`, `modifierRedacteur`, `supprimerRedacteur` | Toutes les opérations Firestore passent par lui |
| **View** | Affiche les écrans et remonte les actions | Aucune requête Firestore directe |

Le contrôleur est créé dans `PageAccueil` puis transmis aux autres pages par
leur constructeur (injection de dépendance).

## Opérations CRUD

| Opération | Méthode du contrôleur | Page |
|---|---|---|
| Create | `ajouterRedacteur(nom, specialite)` | `AjoutRedacteurPage` |
| Read | `redacteursStream` | `RedacteurInfoPage` |
| Update | `modifierRedacteur(id, nom, specialite)` | `ModifierRedacteurPage` |
| Delete | `supprimerRedacteur(id)` | `SupprimerRedacteurPage` |

## Configuration Firebase

1. Projet Firebase `activitefirebase` avec une base **Cloud Firestore**
2. Collection `redacteurs` : chaque document contient `nom` (String) et
   `specialite` (String) ; l'identifiant du document sert d'`id`
3. Application Android enregistrée avec le package `com.example.gestion_redacteurs`
4. Fichier `google-services.json` placé dans `android/app/`
5. Plugin Google Services déclaré dans `android/settings.gradle.kts`
   et appliqué dans `android/app/build.gradle.kts`
6. Dépendances : `firebase_core` et `cloud_firestore`

> Les règles Firestore sont en **mode test** (développement uniquement) ;
> elles ne conviennent pas à une application publiée.

## Exécuter l'application

```bash
flutter pub get
flutter run
```

Prérequis : un émulateur ou un téléphone Android **avec accès à internet**,
et le fichier `google-services.json` dans `android/app/`.

## Tester

```bash
flutter test
```

## Captures d'écran

### Accueil et menu

<p align="center">
  <img src="screenshots/01_accueil.jpg" width="230" alt="Accueil">
  <img src="screenshots/02_drawer.jpg" width="230" alt="Menu Drawer">
</p>

### Ajout et liste

<p align="center">
  <img src="screenshots/03_ajout.jpg" width="230" alt="Ajout d'un rédacteur">
  <img src="screenshots/04_liste.jpg" width="230" alt="Liste des rédacteurs">
</p>

### Modification et suppression

<p align="center">
  <img src="screenshots/05_modification.jpg" width="230" alt="Modification">
  <img src="screenshots/06_suppression.jpg" width="230" alt="Suppression">
</p>

### Succès ajout,modification et suppression

<p align="center">
  <img src="screenshots/07_succès_ajout.jpg" width="230" alt="succès_ajout">
  <img src="screenshots/08_succès_modif.jpg" width="230" alt="succès_modif">
  <img src="screenshots/09_succès_sup.jpg" width="230" alt="succès_sup">
</p>


### Base Firestore

![Collection redacteurs dans Firestore](screenshots/10_firestore.png)

## Auteur

WAOTIEN TRAORE : Cours Développement Mobile, niveau approfondi, Activité n°3