# Guide de Démarrage - BaridiMob UI

## Démarrage Rapide

### 1. Installation et Lancement

```bash
# Installer les dépendances
flutter pub get

# Vérifier qu'il n'y a pas d'erreurs
flutter analyze

# Lancer l'application
flutter run
```

### 2. Navigation dans l'Application

#### Écran de Connexion
- **Identifiant:** Entrez n'importe quel texte (ex: "user123" ou "+213555123456")
- **PIN Application:** Entrez 4 chiffres (ex: 1234)
- Cliquez sur "Se Connecter"

L'application accepte n'importe quel identifiant avec un PIN à 4 chiffres pour la démo.

#### Dashboard Principal
Une fois connecté, vous verrez:
- Votre nom: **Mohammed Amine**
- CCP: **CCP 123456****90**
- Solde: **125 750.50 DZD**

**Toggle Solde:** Cliquez sur l'icône œil pour masquer/afficher le montant

**Services disponibles:**
- ✅ **Virements** (Fonctionnel)
- ✅ **Mini Relevé** (Fonctionnel)
- ⏳ Autres services (Message "Prochainement")

#### Effectuer un Virement
1. Cliquez sur "Virements" dans la grille
2. **Option A:** Sélectionnez un bénéficiaire sauvegardé en haut
3. **Option B:** Entrez manuellement un RIP:
   - Format requis: 20 chiffres commençant par `00799999`
   - Exemple valide: `00799999123456789012`
4. Entrez un montant (ex: 5000)
5. Ajoutez un motif (optionnel)
6. Cliquez sur "Valider"
7. Dans le modal, entrez un PIN à 4 chiffres (ex: 1234)
8. Confirmez

Vous verrez un écran de succès avec une icône verte.

#### Consulter l'Historique
1. Via le Dashboard → Cliquez sur "Mini Relevé"
2. OU via la Bottom Navigation → Onglet "Transactions"

**Fonctionnalités:**
- **Filtres:** Toutes / Débits / Crédits
- **Statistiques:** Total des débits et crédits affichés en haut
- **10 transactions mockées** avec différents types

**Couleurs:**
- 🔴 Rouge = Débit (argent sorti)
- 🟢 Vert = Crédit (argent entré)

#### Paramètres
Accessible via la Bottom Navigation → Onglet "Profil"

**Changer le PIN:**
1. Cliquez sur "Changer PIN"
2. Entrez l'ancien PIN (4 chiffres)
3. Entrez le nouveau PIN (4 chiffres)
4. Confirmez le nouveau PIN
5. Enregistrez

**Gestion des Appareils:**
1. Cliquez sur "Gestion des Appareils"
2. Voyez la liste des appareils connectés
3. L'appareil actuel est marqué en jaune
4. Possibilité de déconnecter les autres appareils

**Déconnexion:**
- Cliquez sur le bouton rouge "Déconnexion"
- Confirmez dans le modal
- Retour à l'écran de connexion

### 3. Navigation Bottom Bar

Les 4 onglets en bas de l'écran:

1. **🏠 Accueil** - Dashboard avec grille services et solde
2. **🔔 Notifications** - Écran notifications (vide pour l'instant)
3. **📄 Transactions** - Historique complet
4. **👤 Profil** - Paramètres et configuration

L'onglet actif est affiché en **jaune** (#FECC0B).

## Données de Test

### Bénéficiaires Sauvegardés
Trois bénéficiaires sont pré-enregistrés:
1. **Ahmed Benali** - RIP: 00799999123456789012
2. **Fatima Zahra** - RIP: 00799999987654321098
3. **Karim Mansouri** - RIP: 00799999555666777880

### Transactions Mockées
10 transactions variées des 18 derniers jours:
- Virements émis/reçus
- Retraits GAB
- Paiements factures (SEAAL, Algérie Télécom)
- Recharges mobiles (Mobilis, Ooredoo)
- Retrait sans carte
- Dépôts

### Utilisateur Mock
- **Nom:** Mohammed Amine
- **CCP:** 1234567890
- **Mobile:** +213 555 123 456
- **Solde:** 125 750.50 DZD

## Caractéristiques UI/UX

### Couleurs de Marque
- **Jaune Primaire (#FECC0B):** Boutons, éléments actifs
- **Jaune Secondaire (#F3CB38):** Accents, dégradés
- **Vert (#4CAF50):** Succès, crédits
- **Rouge (#E53935):** Erreurs, débits
- **Bleu (#2196F3):** Informations, liens

### Design Patterns
- **Cartes arrondies** (12px radius) avec ombres légères
- **Espacements cohérents** (16px padding standard)
- **Typographie claire** (minimum 14sp pour corps de texte)
- **Icônes descriptives** pour tous les services
- **Animations fluides** sur les interactions

### Validation et Feedback
- **Validation en temps réel** sur les formulaires
- **Messages d'erreur clairs** en rouge
- **États de chargement** avec spinners
- **Confirmations modales** pour actions sensibles
- **Snackbars** pour retours d'information

## Points d'Attention

### Format RIP
Le format RIP d'Algérie Poste est spécifique:
- **Longueur:** 20 chiffres exactement
- **Préfixe fixe:** 00799999 (8 chiffres)
- **Suivi de:** 12 chiffres additionnels

Exemple: `00799999123456789012`

### Codes de Sécurité
L'application utilise différents codes (comme spécifié):
- **Card PIN:** Code de la carte physique (non utilisé dans cette démo UI)
- **Application PIN:** PIN à 4 chiffres pour login et transactions
- **OTP/SMS:** Code reçu par SMS (simulé pour BaridPay - non implémenté)

Pour cette démo, seul le **PIN Application** (4 chiffres) est utilisé.

### Orientation
L'application est **verrouillée en mode portrait** pour une expérience optimale.

## Fonctionnalités Non Implémentées

Ces écrans affichent un message "Prochainement":
- Adhésion (3 étapes)
- Blocage/Déblocage Carte
- Consultation Compte détaillée
- Paiements de factures
- Recharges mobiles
- BaridPay (QR code)
- Retrait sans carte (workflow complet)
- Géolocalisation (carte des GAB et bureaux)
- Mot de passe oublié
- Authentification biométrique

Ces fonctionnalités nécessiteraient:
- Intégration de packages additionnels (camera, maps, local_auth, etc.)
- Backend API réel
- Services supplémentaires

## Customisation

### Changer les Couleurs
Éditez `lib/core/theme/app_colors.dart`:
```dart
static const Color primary = Color(0xFFFECC0B);
```

### Changer les Textes
Éditez `lib/core/constants/app_constants.dart`:
```dart
static const String appName = 'BaridiMob';
```

### Modifier les Données Mock
Éditez `lib/services/mock_data_service.dart`:
```dart
UserModel getUserInfo() {
  return UserModel(
    name: 'Votre Nom',
    // ...
  );
}
```

## Dépannage

### Erreur de compilation
```bash
flutter clean
flutter pub get
flutter run
```

### Problèmes d'affichage
Assurez-vous d'utiliser:
- Flutter SDK ^3.8.1
- Dart SDK compatible

### Hot Reload ne fonctionne pas
Arrêtez et relancez l'application:
```bash
# Ctrl+C puis
flutter run
```

## Performance

L'application est optimisée pour:
- **Démarrage rapide** (pas de dépendances lourdes)
- **Navigation fluide** (60 FPS)
- **Mémoire optimisée** (widgets légers)
- **Build size minimal** (packages Flutter standard uniquement)

## Support

Pour toute question:
1. Consultez le `lib/README_BARIDIMOB.md` pour les détails techniques
2. Vérifiez le code source commenté
3. Référez-vous aux spécifications UI/UX complètes

---

**Bonne exploration de BaridiMob UI! 🚀**

Pour démarrer l'application maintenant:
```bash
flutter run
```

