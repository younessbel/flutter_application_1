# BaridiMob - Application Mobile UI

## 🚀 Démarrage Rapide

### Installation et Lancement

```bash
# 1. Installer les dépendances
flutter pub get

# 2. Lancer l'application
flutter run
```

### 🔑 Connexion Test

**Identifiant:** N'importe quel texte (ex: `user123`)  
**PIN:** N'importe quel code à 4 chiffres (ex: `1234`)

## 📱 Écrans Disponibles

✅ **Login** - Connexion avec validation  
✅ **Dashboard** - Solde + Grille de 8 services  
✅ **Virements** - Transferts avec confirmation  
✅ **Historique** - 10 transactions avec filtres  
✅ **Paramètres** - Sécurité + Configuration  

## 🎨 Caractéristiques

- **Design Professionnel** - Couleurs officielles Algérie Poste (#FECC0B)
- **Navigation Intuitive** - Bottom bar + Navigation contextuelle
- **Validation Complète** - Formulaires avec feedback instantané
- **UI Moderne** - Material 3, animations fluides
- **Code Propre** - Architecture modulaire, widgets réutilisables

## 📚 Documentation

- **[GUIDE_DEMARRAGE.md](GUIDE_DEMARRAGE.md)** - Guide utilisateur détaillé
- **[lib/README_BARIDIMOB.md](lib/README_BARIDIMOB.md)** - Documentation technique
- **[IMPLEMENTATION_CHECKLIST.md](IMPLEMENTATION_CHECKLIST.md)** - Checklist complète
- **[NAVIGATION_FLOW.md](NAVIGATION_FLOW.md)** - Structure de navigation

## 🏗️ Structure du Projet

```
lib/
├── core/           # Design system (couleurs, thème)
├── models/         # Modèles de données
├── services/       # Service mock
├── widgets/        # Composants réutilisables
└── screens/        # Écrans principaux
```

## 🎯 Fonctionnalités Implémentées

### Login Screen
- Validation identifiant + PIN
- Gestion des erreurs
- Navigation vers dashboard

### Dashboard Screen
- Carte solde avec toggle visibilité 👁️
- Grille 8 services (2x4)
- Bottom navigation (4 tabs)
- Header personnalisé

### Virements Screen
- Bénéficiaires sauvegardés
- Validation CCP/RIP (20 chiffres, préfixe 00799999)
- Modal confirmation avec PIN
- Écran de succès

### Historique Screen
- Liste 10 transactions mockées
- Filtres: Toutes / Débits / Crédits
- Statistiques débits/crédits
- Couleurs conditionnelles (🔴 Débit / 🟢 Crédit)

### Settings Screen
- Changer PIN (formulaire complet)
- Gestion des appareils
- CGU et Politique de confidentialité
- Déconnexion sécurisée

## 🧩 Composants Réutilisables

- **CustomButton** - Bouton CTA avec états (loading, disabled)
- **CustomTextField** - Champ de saisie avec validation
- **BalanceCard** - Carte solde avec toggle
- **ServiceGridItem** - Item grille services
- **TransactionItem** - Item historique

## 🎨 Design System

### Couleurs de Marque
```dart
Primary:   #FECC0B (Supernova)
Secondary: #F3CB38 (Saffron)
Success:   #4CAF50 (Vert)
Error:     #E53935 (Rouge)
Info:      #2196F3 (Bleu)
```

### Typographie
- Sans-serif lisible
- Minimum 14sp pour corps de texte
- Contraste WCAG respecté

## 📊 Données de Test

### Utilisateur Mock
- **Nom:** Mohammed Amine
- **CCP:** 1234567890
- **Solde:** 125 750.50 DZD

### Bénéficiaires Pré-enregistrés
1. Ahmed Benali - `00799999123456789012`
2. Fatima Zahra - `00799999987654321098`
3. Karim Mansouri - `00799999555666777880`

### Format RIP Valide
```
00799999 + 12 chiffres
Exemple: 00799999123456789012
Total: 20 chiffres
```

## ⚙️ Configuration

### Orientation
Portrait uniquement (verrouillée)

### Plateformes
- ✅ Android
- ✅ iOS
- ✅ Web (compatible)

### Requirements
- Flutter SDK: ^3.8.1
- Dart SDK: Compatible

## 🔍 Commandes Utiles

```bash
# Analyser le code
flutter analyze

# Formater le code
flutter format lib/

# Build Android
flutter build apk --release

# Build iOS
flutter build ios --release
```

## 🎯 Prochaines Étapes

Pour étendre l'application:

1. **API Integration** - Remplacer MockDataService par vraie API (dio)
2. **Écrans Additionnels** - Adhésion, Paiements, BaridPay, etc.
3. **Biométrie** - Intégrer local_auth
4. **Internationalisation** - Français/Arabe avec RTL
5. **Tests** - Unit, Widget, Integration tests

## 📝 Notes Importantes

- **Pas de backend requis** - Données mockées pour la démo
- **Pas de packages externes** - Flutter standard uniquement
- **Pas d'erreurs linter** - Code propre et validé
- **Ready to run** - Aucune configuration additionnelle

## 🌟 Points Forts

✅ Design professionnel et moderne  
✅ Code propre et modulaire  
✅ Navigation intuitive  
✅ Validation complète  
✅ Documentation exhaustive  
✅ Prêt pour production (avec API)  

## 🆘 Support

### Problèmes Communs

**Erreur de compilation:**
```bash
flutter clean
flutter pub get
flutter run
```

**Hot reload ne fonctionne pas:**
Redémarrer l'application avec `R` ou relancer `flutter run`

## 📄 License

Développé pour Algérie Poste - BaridiMob

---

## 🎉 L'Application est Prête!

Pour démarrer maintenant:

```bash
flutter run
```

Puis connectez-vous avec n'importe quel identifiant et un PIN à 4 chiffres.

**Bonne exploration! 🚀**

