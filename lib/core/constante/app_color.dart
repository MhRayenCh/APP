import 'package:flutter/material.dart';

/// Palette principale de l'application (dominante bleue).
class AppColors {
  AppColors._();

  /// Bleu principal (barre du bas, boutons, accents).
  static const Color primary = Color(0xFF1D4ED8);

  /// Bleu clair (états survolés, éléments secondaires).
  static const Color primaryLight = Color(0xFF60A5FA);

  /// Bleu foncé (titres, icônes importantes).
  static const Color primaryDark = Color(0xFF1E3A8A);

  /// Couleur d'arrière-plan douce.
  static const Color background = Color(0xFFF4F8FF);

  /// Couleur de surface (cartes, panneaux).
  static const Color surface = Colors.white;

  /// Accent pour succès / validation.
  static const Color success = Color(0xFF10B981);

  /// Accent pour avertissements.
  static const Color warning = Color(0xFFF59E0B);

  /// Accent pour erreurs.
  static const Color danger = Color(0xFFEF4444);
}


