class AppConstants {
  AppConstants._();

  // Textes généraux
  static const String appName = 'BaridiMob';
  static const String algeriPosteTitle = 'Algérie Poste';

  // Écran Login
  static const String loginTitle = 'Connexion';
  static const String identifierLabel = 'Identifiant ou Numéro Mobile';
  static const String applicationPinLabel = 'PIN Application';
  static const String loginButton = 'Se Connecter';
  static const String adhesionLink = 'Adhésion';
  static const String forgotPasswordLink = 'Mot de Passe Oublié';
  static const String usePinLink = 'Utiliser le PIN';

  // Dashboard
  static const String dashboardTitle = 'Accueil';
  static const String balanceLabel = 'Solde Actuel';
  static const String accountLabel = 'Compte CCP';
  static const String welcomeMessage = 'Bienvenue';

  // Services
  static const String consultationCompte = 'Consultation\nCompte';
  static const String virements = 'Virements';
  static const String blocageDeblocageCarte = 'Blocage/Déblocage\nCarte';
  static const String miniReleve = 'Mini Relevé';
  static const String paiements = 'Paiements';
  static const String recharges = 'Recharges';
  static const String retraitSansCarte = 'Retrait Sans\nCarte';
  static const String geoLocalisation = 'Géo-localisation';

  // Bottom Navigation
  static const String homeTab = 'Accueil';
  static const String notificationsTab = 'Notifications';
  static const String transactionsTab = 'Transactions';
  static const String profileTab = 'Profil';

  // Virements
  static const String virementsTitle = 'Virement';
  static const String beneficiaryLabel = 'CCP/RIP Bénéficiaire';
  static const String amountLabel = 'Montant (DZD)';
  static const String motifLabel = 'Motif (optionnel)';
  static const String savedTemplatesTitle = 'Modèles Sauvegardés';
  static const String validateButton = 'Valider';
  static const String confirmTransferTitle = 'Confirmer le Virement';
  static const String enterAppPinMessage =
      'Entrez votre PIN Application pour confirmer';
  static const String transferSuccessTitle = 'Virement Réussi';
  static const String transferSuccessMessage =
      'Votre virement a été effectué avec succès';

  // Historique
  static const String historiqueTitle = 'Historique des Transactions';
  static const String filterByDate = 'Filtrer par Date';
  static const String filterByType = 'Filtrer par Type';
  static const String allTransactions = 'Toutes';
  static const String debits = 'Débits';
  static const String credits = 'Crédits';

  // Settings
  static const String settingsTitle = 'Paramètres';
  static const String securitySection = 'Sécurité';
  static const String changePinTitle = 'Changer PIN';
  static const String deviceManagementTitle = 'Gestion des Appareils';
  static const String generalSection = 'Général';
  static const String changeLanguageTitle = 'Changer Langue';
  static const String legalSection = 'Légal';
  static const String termsAndConditions =
      'Conditions Générales d\'Utilisation';
  static const String privacyPolicy = 'Politique de Confidentialité';

  // PIN Change
  static const String oldPinLabel = 'Ancien PIN';
  static const String newPinLabel = 'Nouveau PIN';
  static const String confirmPinLabel = 'Confirmer le Nouveau PIN';
  static const String savePinButton = 'Enregistrer';
  static const String pinChangedSuccess = 'PIN modifié avec succès';

  // Messages
  static const String loading = 'Chargement...';
  static const String okButton = 'OK';
  static const String cancelButton = 'Annuler';
  static const String confirmButton = 'Confirmer';
  static const String closeButton = 'Fermer';

  // Validation
  static const String fieldRequired = 'Ce champ est requis';
  static const String invalidFormat = 'Format invalide';
  static const String invalidAmount = 'Montant invalide';
  static const String invalidCCP = 'Numéro CCP/RIP invalide';
  static const String pinMustBe4Digits = 'Le PIN doit contenir 4 chiffres';
  static const String pinsDoNotMatch = 'Les PINs ne correspondent pas';

  // Currency
  static const String currencyDZD = 'DZD';

  // Formats
  static const int ccpRipLength = 20;
  static const int pinLength = 4;
}
