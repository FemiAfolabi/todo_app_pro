// lib/core/theme/theme_provider.dart

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    // Pratique de senior : par défaut, on respecte le choix global
    // des paramètres du téléphone de l'utilisateur (système).
    return ThemeMode.system;
  }

  void toggleTheme() {
    // Si on est en mode clair (ou système), on passe en sombre, sinon on repasse en clair.
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}
