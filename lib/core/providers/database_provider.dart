// lib/core/providers/database_provider.dart

import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'database_provider.g.dart';

// keepAlive: true signifie que ce tuyau ne doit jamais être détruit,
// car on a besoin de la base de données pendant toute la vie de l'application.
@Riverpod(keepAlive: true)
Isar isar(IsarRef ref) {
  // Pratique de Senior : On crée le tuyau, mais on ne met pas l'eau dedans ici.
  // L'instance d'Isar prend du temps à s'ouvrir (async), on ne peut pas la créer
  // de manière synchrone ici. On lance donc une erreur volontaire.
  // Nous allons "écraser" cette erreur en injectant la vraie instance dans le main.dart.
  throw UnimplementedError('L\'instance Isar doit être injectée dans le main');
}
