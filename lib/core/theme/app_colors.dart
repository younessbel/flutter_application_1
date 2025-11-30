import 'package:flutter/material.dart';

/// Couleurs officielles BaridiMob / Algérie Poste
class AppColors {
  AppColors._();

  // Couleurs de marque
  static const Color primary = Color(0xFFFECC0B); // Supernova #FECC0B
  static const Color secondary = Color(0xFFF3CB38); // Saffron #F3CB38

  // Couleurs système
  static const Color success = Color(0xFF4CAF50); // Vert pour succès
  static const Color error = Color(0xFFE53935); // Rouge pour erreurs
  static const Color info = Color(0xFF2196F3); // Bleu pour informations

  // Couleurs neutres
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textDisabled = Color(0xFFBDBDBD);

  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE0E0E0);

  // Couleurs de bordure
  static const Color borderDefault = Color(0xFFE0E0E0);
  static const Color borderFocus = primary;

  // États des boutons
  static const Color buttonDisabled = Color(0xFFE0E0E0);
  static const Color buttonPressed = Color(0xFFCBA609); // primary à ~80%
}
