# 🛍️ Samarket Flutter — Super App Commerce & Services

Samarket est une **super application mobile** pour le marché africain (Cameroun en priorité) permettant d'acheter, vendre, trouver des services, gérer des boutiques en ligne, consulter des annonces immobilières et communiquer directement entre utilisateurs.

---

## ✨ Fonctionnalités

| Écran | Description |
|-------|-------------|
| 🎬 Splash | Animation logo + chargement |
| 📖 Onboarding | 3 slides animées avec indicateur |
| 🔐 Auth | Connexion & inscription avec validations et animations |
| 🏠 Accueil | Hero card, filtres catégories, liste d'annonces |
| 📋 Détail annonce | Carousel photos + lightbox fullscreen, stats, vendeur cliquable |
| 👤 Profil vendeur | Onglets Publications (cliquables) / À propos / Avis |
| 💬 Messages | Liste de conversations + chat temps-réel (statique) |
| ❤️ Favoris | Annonces sauvegardées |
| ➕ Publier | Formulaire de publication avec sélecteur de type |
| 👤 Mon profil | Publications avec images cliquables, liens de gestion |

---

## 🏗️ Architecture des fichiers

```
samarket_flutter/
├── lib/
│   ├── main.dart                        ← Point d'entrée, splash, routing
│   │
│   ├── core/
│   │   ├── theme/
│   │   │   └── app_theme.dart           ← Couleurs, typography, ThemeData
│   │   └── utils/
│   │       └── app_state.dart           ← Provider global (ChangeNotifier)
│   │
│   ├── data/
│   │   ├── models/
│   │   │   └── models.dart              ← Listing, Seller, Shop, Agency, Chat…
│   │   └── mock_data.dart               ← Toutes les données statiques
│   │
│   ├── shared/
│   │   └── widgets/
│   │       ├── widgets.dart             ← AppBadge, Button, Input, Avatar, Card…
│   │       ├── listing_card.dart        ← Carte annonce réutilisable
│   │       └── photo_carousel.dart      ← Carousel + lightbox fullscreen
│   │
│   └── features/
│       ├── onboarding/
│       │   └── onboarding_screen.dart
│       ├── auth/
│       │   └── auth_screen.dart
│       ├── home/
│       │   ├── home_screen.dart
│       │   └── main_shell.dart          ← BottomNavigationBar
│       ├── listing/
│       │   └── listing_detail_screen.dart
│       ├── seller/
│       │   └── seller_profile_screen.dart
│       ├── chat/
│       │   └── messages_screen.dart
│       ├── favorites/
│       │   └── favorites_screen.dart
│       ├── publish/
│       │   └── publish_screen.dart
│       └── profile/
│           └── profile_screen.dart
│
├── android/
│   └── app/src/main/
│       └── AndroidManifest.xml
│
├── assets/
│   └── images/                          ← (vide, images chargées depuis URL)
│
└── pubspec.yaml                         ← Dépendances Flutter
```

---

## 📦 Dépendances principales

| Package | Rôle |
|---------|------|
| `flutter_animate` | Animations fluides (splash, onboarding, auth, listes) |
| `google_fonts` | Police DM Sans + Orbitron (identique au web) |
| `cached_network_image` | Chargement d'images réseau avec cache |
| `provider` | Gestion d'état global |
| `smooth_page_indicator` | Dots animés sur l'onboarding |
| `go_router` | Routing (prêt pour extension) |

---

## 🚀 Étapes pour tester sur émulateur Android

### Prérequis

- [Flutter SDK](https://flutter.dev/docs/get-started/install) ≥ 3.3.0
- Android Studio avec un émulateur configuré (Android 10+ recommandé)
- Java 17

Vérifiez votre installation :
```bash
flutter doctor
```

---

### 1. Extraire le projet

```bash
unzip samarket-flutter.zip -d samarket-flutter
cd samarket-flutter
```

---

### 2. Installer les dépendances

```bash
flutter pub get
```

---

### 3. Démarrer un émulateur Android

**Via Android Studio :**
- Ouvrez Android Studio → Device Manager → ▶️ sur un émulateur existant
- Ou créez-en un : New Device → Pixel 7 → Android 14 (API 34)

**Via terminal :**
```bash
# Lister les émulateurs disponibles
flutter emulators

# Lancer un émulateur
flutter emulators --launch <emulator_id>

# Vérifier qu'il est détecté
flutter devices
```

---

### 4. Lancer l'application

```bash
flutter run
```

Pour un build release plus rapide :
```bash
flutter run --release
```

Pour cibler un appareil spécifique :
```bash
flutter run -d emulator-5554
```

---

### 5. Navigation dans l'app

1. **Splash** → logo animé (2 secondes automatiques)
2. **Onboarding** → 3 slides, bouton "Commencer"
3. **Connexion** → champs pré-remplis, appuyer "Se connecter"
4. **Accueil** → filtrer par catégorie, appuyer sur une annonce
5. **Détail annonce** → scroller les photos (swipe), appuyer sur la photo pour le lightbox
6. **Profil vendeur** → onglet Publications → cliquer une annonce (s'ouvre par-dessus)
7. **Bottom nav** → Messages, Favoris, Profil, Publier

---

## 🎨 Design System

Les tokens de design sont fidèles à la version React :

```dart
// Couleurs principales
AppColors.orange      // #F47F18 — couleur brand principale
AppColors.dark        // #0C1220 — arrière-plan sombre
AppColors.bg          // #F4F6FB — fond app
AppColors.panel       // #FFFFFF — cartes

// Typographie
GoogleFonts.orbitron  // Titres brand (SAMARKET)
GoogleFonts.dmSans    // Corps de texte
```

---

## 📱 Screenshots du flux

```
Splash → Onboarding (3 slides) → Auth (Login/Register)
    → Accueil (filtres + listings)
        → Détail annonce (photos + lightbox + vendeur)
            → Profil vendeur (onglets)
    → Messages (liste + chat)
    → Favoris
    → Publier (formulaire)
    → Mon profil (publications cliquables)
```

---

## 🔧 Extension future

- [ ] Intégration API backend Django REST
- [ ] Authentification JWT réelle
- [ ] Push notifications (Firebase)
- [ ] Paiement Mobile Money
- [ ] Géolocalisation + filtres par ville
- [ ] Mode hors-ligne avec SQLite

---

## 👨‍💻 Développé par

**PROXYM GROUP** — Douala, Cameroun  
Projet : Samarket v4.0 — Super App Commerce & Services Africain
