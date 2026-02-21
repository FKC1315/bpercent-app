# 🟡 B-Percent

**Plateforme d'affiliation participative pour la vente de matériel informatique**

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

---

## 📋 Table des matières

- [À propos](#-à-propos)
- [Fonctionnalités](#-fonctionnalités)
- [Technologies utilisées](#-technologies-utilisées)
- [Prérequis](#-prérequis)
- [Installation](#-installation)
- [Configuration Firebase](#-configuration-firebase)
- [Utilisation](#-utilisation)
- [Architecture](#-architecture)
- [Captures d'écran](#-captures-décran)
- [Contributions](#-contributions)
- [Licence](#-licence)

---

## 🎯 À propos

**B-Percent** transforme le modèle traditionnel de vente de matériel informatique en permettant à chaque utilisateur de devenir un partenaire commercial. Au lieu d'investir massivement dans la publicité, l'entreprise partage sa marge bénéficiaire avec ses utilisateurs qui recommandent les produits.

### 💡 Principe de fonctionnement

1. **Le Référent** s'inscrit et obtient des liens d'affiliation uniques
2. **La Recommandation** : Il partage ces liens via WhatsApp, réseaux sociaux, etc.
3. **La Vente** : Un client achète via le lien
4. **Le Bonus** : 10% de la marge brute est automatiquement créditée dans le portefeuille du référent

---

## ✨ Fonctionnalités

### 👤 Pour les Référents (Utilisateurs)

- ✅ **Authentification sécurisée** (Firebase Auth)
- ✅ **Catalogue produits** avec recherche et filtres par catégorie
- ✅ **Génération de liens d'affiliation** uniques par produit
- ✅ **Calcul automatique des commissions** (10% de la marge)
- ✅ **Portefeuille virtuel** avec solde en temps réel
- ✅ **Historique des transactions** détaillé
- ✅ **Suivi des ventes** personnalisées avec statistiques
- ✅ **Partage natif** avec image et description du produit
- ✅ **Dark/Light mode** avec persistance

### 🔐 Pour l'Admin

- ✅ **Dashboard complet** avec KPIs en temps réel
  - Nombre total de ventes
  - Chiffre d'affaires total
  - Commissions versées
  - CA moyen par vente
- ✅ **Gestion des produits** (CRUD complet)
  - Ajout avec nom, prix, marge, stock, image, description
  - Modification et suppression
  - Gestion du stock en temps réel
- ✅ **Analytics détaillées**
  - CA par produit
  - Nombre de ventes par produit
  - Classement des meilleurs "Opérateurs BP"
  - Commissions par référent

---

## 🛠 Technologies utilisées

| Technologie | Version | Utilisation |
|-------------|---------|-------------|
| **Flutter** | 3.x | Framework multiplateforme (Web, Android, iOS) |
| **Dart** | 3.x | Langage de programmation |
| **Firebase Auth** | 5.0.0 | Authentification sécurisée |
| **Cloud Firestore** | 5.0.0 | Base de données NoSQL temps réel |
| **Provider** | 6.1.0 | State management |
| **HTTP** | 1.2.0 | Requêtes réseau pour JSON externe |
| **SharedPreferences** | 2.2.0 | Cache local et préférences |
| **share_plus** | 10.1.2 | Partage natif mobile |

---

## 📦 Prérequis

Avant de commencer, assurez-vous d'avoir installé :

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.10.7 ou supérieur)
- [Dart SDK](https://dart.dev/get-dart) (3.x)
- [Android Studio](https://developer.android.com/studio) ou [VS Code](https://code.visualstudio.com/)
- [Git](https://git-scm.com/)
- Un compte [Firebase](https://console.firebase.google.com/)

---

## 🚀 Installation

### 1. Cloner le repository

```bash
git clone https://github.com/VOTRE_USERNAME/bpercent-app.git
cd bpercent-app
```

### 2. Installer les dépendances

```bash
flutter pub get
```

### 3. Vérifier l'installation

```bash
flutter doctor
```

Assurez-vous que tous les composants nécessaires sont installés (✓).

---

## 🔥 Configuration Firebase

### 1. Créer un projet Firebase

1. Allez sur [Firebase Console](https://console.firebase.google.com/)
2. Créez un nouveau projet nommé **`bpercent`**
3. Activez **Authentication** → Provider **Email/Password**
4. Activez **Cloud Firestore** → Région **europe-west**

### 2. Configurer Firebase dans le projet

```bash
# Installer FlutterFire CLI
dart pub global activate flutterfire_cli

# Configurer Firebase (suivez les instructions)
flutterfire configure
```

Cette commande va :
- Détecter vos projets Firebase
- Générer les fichiers de configuration nécessaires
- Créer `firebase_options.dart` automatiquement

### 3. Règles de sécurité Firestore

Dans la **Console Firebase → Firestore → Règles**, copiez :

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    match /sales/{saleId} {
      allow read, write: if request.auth != null;
    }
    match /wallet_transactions/{transactionId} {
      allow read, write: if request.auth != null;
    }
    match /products/{productId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

### 4. Structure des collections Firestore

L'application créera automatiquement 4 collections :

- **`users`** : Profils utilisateurs (rôle, portefeuille, code parrainage)
- **`products`** : Catalogue des produits (géré par l'admin)
- **`sales`** : Historique des ventes par affiliation
- **`wallet_transactions`** : Transactions du portefeuille

---

## 💻 Utilisation

### Lancer en mode développement (Web)

```bash
flutter run -d chrome
```

### Lancer sur Android

```bash
# Connecter un appareil Android ou lancer un émulateur
flutter devices

# Lancer l'app
flutter run
```

### Build APK de production

```bash
flutter build apk --release --no-tree-shake-icons
```

L'APK sera généré dans : `build/app/outputs/flutter-apk/app-release.apk`

### Build Web de production

```bash
flutter build web --release
```

Les fichiers seront dans : `build/web/`

---

## 🏗 Architecture

### Structure du projet

```
lib/
├── main.dart                           # Point d'entrée + configuration Firebase
├── firebase_options.dart               # Configuration Firebase générée
├── models/
│   └── product.dart                   # Modèle Product avec fromJson()
├── services/
│   ├── product_service.dart           # Gestion catalogue JSON + cache
│   └── sale_service.dart              # Enregistrement des ventes
├── providers/
│   └── theme_provider.dart            # State management Dark/Light mode
└── screens/
    ├── login_screen.dart              # Authentification
    ├── register_screen.dart           # Inscription + création profil
    ├── home_screen.dart               # Accueil (détecte role admin/referent)
    ├── catalogue_screen.dart          # Liste produits + recherche/filtres
    ├── product_detail_screen.dart     # Détail + génération lien affiliation
    ├── wallet_screen.dart             # Portefeuille + historique transactions
    ├── sales_screen.dart              # Suivi des ventes personnelles
    └── admin/
        ├── admin_dashboard_screen.dart    # Dashboard avec KPIs
        ├── admin_products_screen.dart     # Liste des produits (admin)
        ├── add_product_screen.dart        # Formulaire ajout produit
        └── edit_product_screen.dart       # Formulaire modification produit
```

### Schéma d'architecture

```
┌─────────────────────────────────────────┐
│        APPLICATION FLUTTER              │
│         (Web + Android + iOS)           │
└─────────────────────────────────────────┘
              │
    ┌─────────┼─────────┐
    │         │         │
    ▼         ▼         ▼
┌─────────┐ ┌────────┐ ┌──────────────┐
│Firebase │ │ GitHub │ │SharedPrefs   │
│Auth +   │ │  Raw   │ │(Cache local) │
│Firestore│ │ (JSON) │ └──────────────┘
└─────────┘ └────────┘
```

---

## 📸 Captures d'écran

### Interface Référent

| Login | Catalogue | Détail Produit |
|-------|-----------|----------------|
| ![Login](screenshots/login.png) | ![Catalogue](screenshots/catalogue.png) | ![Detail](screenshots/detail.png) |

| Portefeuille | Mes Ventes | Dark Mode |
|--------------|------------|-----------|
| ![Wallet](screenshots/wallet.png) | ![Sales](screenshots/sales.png) | ![Dark](screenshots/dark.png) |

### Interface Admin

| Dashboard | Gestion Produits | Ajout Produit |
|-----------|------------------|---------------|
| ![Dashboard](screenshots/admin_dashboard.png) | ![Products](screenshots/admin_products.png) | ![Add](screenshots/admin_add.png) |

---

## 👥 Rôles et Permissions

### Référent (Utilisateur par défaut)
- Consulter le catalogue
- Générer des liens d'affiliation
- Suivre ses ventes et commissions
- Gérer son portefeuille

### Admin
- Accès au dashboard avec analytics
- Gestion complète des produits (CRUD)
- Suivi des performances de tous les référents
- Validation des ventes (à venir)

**Pour devenir admin :** Modifiez le champ `role` de `"referent"` à `"admin"` dans Firestore → Collection `users`.

---

## 🔐 Sécurité

- ✅ Authentification Firebase avec tokens JWT
- ✅ Règles de sécurité Firestore granulaires
- ✅ Validation côté serveur via Firestore Rules
- ✅ Chiffrement des mots de passe (bcrypt via Firebase)
- ✅ Protection contre les injections NoSQL
- ✅ HTTPS obligatoire pour toutes les requêtes

---

## 🌍 Déploiement

### Firebase Hosting (Web)

```bash
# Installer Firebase CLI
npm install -g firebase-tools

# Se connecter
firebase login

# Initialiser
firebase init hosting

# Build et déployer
flutter build web --release
firebase deploy --only hosting
```

### Google Play Store (Android)

1. Créer un compte Google Play Developer
2. Générer une clé de signature :
   ```bash
   keytool -genkey -v -keystore ~/release-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias release
   ```
3. Configurer `android/key.properties`
4. Build l'App Bundle :
   ```bash
   flutter build appbundle --release
   ```
5. Upload sur la Play Console

---

## 📈 Roadmap

### Phase 1 ✅ (Complétée)
- [x] Authentification et gestion utilisateurs
- [x] Catalogue produits avec recherche/filtres
- [x] Système d'affiliation complet
- [x] Portefeuille virtuel en temps réel
- [x] Panel admin avec dashboard
- [x] Dark/Light mode

### Phase 2 🚧 (En cours)
- [ ] Collecte du numéro de téléphone
- [ ] Page de profil utilisateur
- [ ] Système de commande en ligne
- [ ] Amélioration du partage (image + description)

### Phase 3 🔮 (Futur)
- [ ] Système de niveaux (Opérateur → Promoteur → Ambassadeur)
- [ ] Commissions variables par niveau
- [ ] Notifications push Firebase
- [ ] Paiement mobile intégré (MTN, Moov)
- [ ] Programme de parrainage multi-niveaux
- [ ] Export PDF de l'historique

---

## 🤝 Contributions

Les contributions sont les bienvenues ! Pour contribuer :

1. Fork le projet
2. Créez une branche (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrez une Pull Request

---

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

---

## 👨‍💻 Auteur

**[Votre Nom]**
- GitHub: [FKC1315](https://github.com/VotreUsername)
- Email: claudefolly15@gmail.com

---

## 🙏 Remerciements

- [Flutter](https://flutter.dev) pour le framework multiplateforme
- [Firebase](https://firebase.google.com) pour l'infrastructure backend
- [Unsplash](https://unsplash.com) pour les images des produits
- La communauté Flutter pour le support et les packages

---

## 📞 Support

Pour toute question ou problème :
- Ouvrir une [issue](https://github.com/VotreUsername/bpercent-app/issues)
- Contacter par email : support@bpercent.app

---

**Fait avec ❤️ et Flutter**
