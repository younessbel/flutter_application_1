# BaridiMob - Interface Utilisateur

## Vue d'ensemble

Cette implémentation fournit une interface utilisateur complète et professionnelle pour l'application mobile BaridiMob d'Algérie Poste, respectant toutes les spécifications UI/UX détaillées.

## Structure du Projet

```
lib/
├── main.dart                   # Point d'entrée de l'application
├── core/
│   ├── theme/
│   │   ├── app_colors.dart    # Couleurs de marque (#FECC0B, #F3CB38, etc.)
│   │   └── app_theme.dart     # Thème Material complet
│   └── constants/
│       └── app_constants.dart # Textes et constantes
├── models/
│   ├── user_model.dart        # Modèle utilisateur
│   ├── transaction_model.dart # Modèle transaction
│   └── account_model.dart     # Modèle compte
├── services/
│   └── mock_data_service.dart # Service de données simulées
├── widgets/
│   ├── custom_button.dart     # Bouton CTA jaune personnalisé
│   ├── custom_text_field.dart # Champ de saisie personnalisé
│   ├── balance_card.dart      # Carte solde avec toggle
│   ├── service_grid_item.dart # Item grille services
│   └── transaction_item.dart  # Item liste transactions
└── screens/
    ├── login_screen.dart      # Écran de connexion
    ├── dashboard_screen.dart  # Dashboard principal
    ├── virements_screen.dart  # Écran virements
    ├── historique_screen.dart # Historique transactions
    └── settings_screen.dart   # Paramètres
```

## Écrans Implémentés

### 1. Login Screen (`login_screen.dart`)
- Logo Algérie Poste
- Champs: Identifiant et PIN Application (4 chiffres)
- Bouton connexion avec état de chargement
- Liens vers Adhésion et Récupération PIN
- Note sur l'authentification biométrique

**Identifiants de test:** N'importe quel identifiant avec un PIN à 4 chiffres (ex: 1234)

### 2. Dashboard Screen (`dashboard_screen.dart`)
- Header avec nom utilisateur et CCP masqué
- Carte de solde avec toggle de visibilité (œil)
- Grille de services 2x4:
  - Consultation Compte
  - Virements (fonctionnel)
  - Blocage/Déblocage Carte
  - Mini Relevé (fonctionnel)
  - Paiements
  - Recharges
  - Retrait Sans Carte
  - Géo-localisation
- Bottom Navigation Bar (4 tabs):
  - Accueil
  - Notifications
  - Transactions (affiche l'historique)
  - Profil (affiche les paramètres)

### 3. Virements Screen (`virements_screen.dart`)
- Liste de bénéficiaires sauvegardés (sélection rapide)
- Champs de formulaire:
  - CCP/RIP (20 chiffres, validation format)
  - Montant en DZD
  - Motif (optionnel)
- Modal de confirmation avec demande PIN Application
- Écran de succès

**Format RIP valide:** Doit commencer par `00799999` + 12 chiffres supplémentaires

### 4. Historique Screen (`historique_screen.dart`)
- Liste des transactions avec icônes
- Filtres: Toutes, Débits, Crédits
- Statistiques: Total débits/crédits
- Transactions colorées (rouge = débit, vert = crédit)
- 10 transactions mockées

### 5. Settings Screen (`settings_screen.dart`)
- **Sécurité:**
  - Changer PIN (formulaire avec validation)
  - Gestion des appareils connectés
- **Général:**
  - Changement de langue (mockée)
- **Légal:**
  - CGU et Politique de confidentialité
- Bouton déconnexion

## Design System

### Couleurs Officielles
- **Primary (#FECC0B):** Boutons CTA, éléments actifs
- **Secondary (#F3CB38):** Accents et dégradés
- **Success (#4CAF50):** Transactions crédit, succès
- **Error (#E53935):** Transactions débit, erreurs
- **Info (#2196F3):** Liens informatifs

### Composants Réutilisables

#### CustomButton
Bouton avec états (loading, disabled, outlined) et couleur primaire par défaut.

```dart
CustomButton(
  text: 'Se Connecter',
  onPressed: () {},
  isLoading: false,
)
```

#### CustomTextField
Champ de saisie avec label, validation et masquage.

```dart
CustomTextField(
  label: 'PIN Application',
  obscureText: true,
  maxLength: 4,
  validator: (value) => ...,
)
```

#### BalanceCard
Carte de solde avec toggle de visibilité instantané.

```dart
BalanceCard(balance: 125750.50)
```

#### ServiceGridItem
Item de grille pour les services du dashboard.

```dart
ServiceGridItem(
  icon: Icons.swap_horiz,
  label: 'Virements',
  onTap: () {},
)
```

#### TransactionItem
Item de liste pour l'historique.

```dart
TransactionItem(transaction: transaction)
```

## Navigation

La navigation utilise `MaterialPageRoute` (pas de routes nommées):

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => VirementsScreen()),
);
```

## Gestion d'État

Utilisation de `setState()` pour la gestion locale:
- Toggle visibilité solde
- Filtres historique
- États de chargement
- Navigation bottom bar

## Service Mock

Le `MockDataService` fournit des données simulées:
- Informations utilisateur
- Liste de transactions
- Bénéficiaires sauvegardés
- Validation login/virements (Future.delayed)
- Appareils connectés

## Validation

### CCP/RIP
- Format: 20 chiffres
- Préfixe requis: `00799999`
- Validation client-side avec RegExp

### PIN Application
- Format: 4 chiffres
- Validation sur tous les écrans de saisie PIN

### Montant
- Accepte `,` ou `.` comme séparateur décimal
- Doit être > 0

## Fonctionnalités Spéciales

### Toggle Solde
- Clic sur l'icône œil
- Changement instantané entre montant et `****.**`
- Pas de rafraîchissement de page

### Filtres Historique
- Toutes / Débits / Crédits
- Mise à jour instantanée de la liste
- Statistiques recalculées

### Modals de Confirmation
- Modal PIN pour virements
- Clavier numérique auto-focus
- Validation avant traitement

### Bottom Navigation
- 4 tabs fixes
- Indicateur actif en jaune (#FECC0B)
- Navigation fluide entre sections

## Accessibilité

- Contraste WCAG respecté
- Taille de police minimum: 14sp
- Espacements cohérents: 16px standard
- Icônes descriptives
- Labels explicites (différenciation Card PIN / App PIN / OTP)

## Prochaines Étapes

Pour étendre l'application:

1. **Intégration API réelle:**
   - Remplacer `MockDataService` par un vrai service HTTP (dio)
   - Implémenter les endpoints backend

2. **Écrans additionnels:**
   - Adhésion (3 étapes)
   - Blocage/Déblocage carte
   - Paiements de factures
   - Recharges mobiles
   - BaridPay (QR code scanner)
   - Géolocalisation (maps)
   - Retrait sans carte

3. **Fonctionnalités avancées:**
   - Authentification biométrique (local_auth)
   - Notifications push
   - Internationalisation (i18n/l10n avec RTL)
   - Gestion offline
   - Cache persistant

4. **Tests:**
   - Unit tests (modèles, services)
   - Widget tests (composants)
   - Integration tests (flows complets)

## Dépendances

Packages Flutter standard uniquement:
- flutter/material.dart
- flutter/services.dart

Aucune dépendance externe requise pour cette version UI.

## Commandes Utiles

```bash
# Lancer l'application
flutter run

# Vérifier les erreurs
flutter analyze

# Formater le code
flutter format lib/

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

## Notes de Développement

- **Orientation:** Portrait uniquement
- **Plateformes testées:** Android, iOS
- **Version Flutter:** SDK ^3.8.1
- **Material Design:** Material 3 (useMaterial3: true)

## Contact & Support

Pour toute question sur l'implémentation, référez-vous aux spécifications UI/UX complètes ou consultez la documentation Flutter.

---

**Version:** 1.0.0  
**Date:** Novembre 2025  
**Développé pour:** Algérie Poste - BaridiMob

