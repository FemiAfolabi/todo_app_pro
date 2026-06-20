// lib/core/providers/repository_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/isar_todo_repository.dart';
import '../../domain/repositories/todo_repository.dart';
import 'database_provider.dart';

part 'repository_provider.g.dart';

@Riverpod(keepAlive: true)
TodoRepository todoRepository(TodoRepositoryRef ref) {
  // 1. On ouvre le robinet du premier tuyau pour récupérer Isar
  final isar = ref.watch(isarProvider);

  // 2. On donne Isar à notre implémentation concrète,
  // et on retourne le tout sous la forme du contrat abstrait (TodoRepository)
  return IsarTodoRepository(isar);
}
