// lib/presentation/providers/todo_list_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/providers/repository_provider.dart';
import '../../domain/entities/todo.dart';

// Le fichier qui sera généré
part 'todo_list_provider.g.dart';

@riverpod
class TodoList extends _$TodoList {
  /// La méthode build() est le cœur du Notifier.
  /// Elle est appelée automatiquement à l'affichage de l'écran pour charger l'état initial.
  @override
  Future<List<Todo>> build() async {
    // On récupère notre contrat (le Repository)
    final repository = ref.watch(todoRepositoryProvider);

    // On lance la requête de lecture
    final result = await repository.getTodos();

    // fpdart en action : on déplie (fold) notre Either
    return result.fold(
      (failure) => throw Exception(failure.message), // Déclenche l'état error
      (todos) => todos, // Déclenche l'état data
    );
  }

  /// Action : Ajouter une tâche
  Future<void> addTodo(Todo todo) async {
    // On passe temporairement l'état en mode "chargement" pour l'UI
    state = const AsyncValue.loading();

    // On récupère le repository et on ajoute la tâche dans Isar
    final repository = ref.read(todoRepositoryProvider);
    await repository.addTodo(todo);

    // On invalide l'état actuel : cela force Riverpod à rappeler la méthode build()
    // pour récupérer la liste mise à jour et fraîche depuis la base de données.
    ref.invalidateSelf();
  }

  /// Action : Mettre à jour une tâche (ex: la cocher/décocher)
  Future<void> toggleTodo(Todo todo) async {
    // On crée un clone de la tâche avec l'état inversé grâce à freezed
    final updatedTodo = todo.copyWith(isCompleted: !todo.isCompleted);

    final repository = ref.read(todoRepositoryProvider);
    await repository.updateTodo(updatedTodo);

    ref.invalidateSelf();
  }

  /// Action : Supprimer une tâche
  Future<void> deleteTodo(String id) async {
    final repository = ref.read(todoRepositoryProvider);
    await repository.deleteTodo(id);

    ref.invalidateSelf();
  }
}
