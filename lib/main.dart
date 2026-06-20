import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:todo_app_pro/core/providers/database_provider.dart';
import 'package:todo_app_pro/core/router/app_router.dart';
import 'package:todo_app_pro/core/theme/theme_provider.dart';
import 'package:todo_app_pro/l10n/app_localizations.dart';
import 'data/models/todo_model.dart';

// 1. Le main devient asynchrone pour pouvoir "attendre" des processus natifs
void main() async {
  // 2. Ligne de sécurité obligatoire. Elle dit à Flutter :
  // "Assure-toi que les ponts entre Dart et le système (Android/iOS) sont prêts
  // avant que je ne demande l'accès au disque dur."
  WidgetsFlutterBinding.ensureInitialized();

  // 3. On demande poliment au système un dossier sécurisé pour stocker nos données
  final dir = await getApplicationDocumentsDirectory();

  // 4. On ouvre l'unique instance d'Isar en lui donnant le "Schéma" de notre modèle
  // et le chemin vers le dossier.
  final isar = await Isar.open([TodoModelSchema], directory: dir.path);

  runApp(
    // ProviderScope est le grand réservoir d'eau de notre restaurant.
    // Il doit englober toute l'application.
    ProviderScope(
      overrides: [
        // C'est ICI qu'on écrase l'erreur UnimplementedError en injectant
        // la véritable instance d'Isar que nous venons d'ouvrir !
        isarProvider.overrideWithValue(isar),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    // On écoute l'état de l'interrupteur
    final themeMode = ref.watch(themeModeNotifierProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      // Configuration des palettes de couleurs (Material 3 par défaut)
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      // Le paramètre qui bascule dynamiquement
      themeMode: themeMode,

      // 1. On transmet les outils de traduction générés par Flutter
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      // 2. On indique les langues officiellement supportées (fr, en)
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
