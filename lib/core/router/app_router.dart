// lib/core/router/app_router.dart

import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:todo_app_pro/presentation/screens/splash_screen.dart';
import '../../presentation/screens/todo_screen.dart';

// Le fichier généré par notre ouvrier
part 'app_router.g.dart';

/// keepAlive: true indique que le routeur ne doit jamais être détruit
@Riverpod(keepAlive: true)
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    // La page de démarrage par défaut
    initialLocation: '/splash',

    // Notre carte contenant toutes les adresses de l'application
    routes: [
      GoRoute(
        path: '/todos',
        name: 'todos', // Donner un nom permet de naviguer plus facilement
        builder: (context, state) => const TodoScreen(),
      ),
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      // Nous ajouterons la route /splash ici très bientôt !
    ],
  );
}
