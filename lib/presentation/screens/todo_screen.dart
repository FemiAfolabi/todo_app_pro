// lib/presentation/screens/todo_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app_pro/core/theme/theme_provider.dart';
import 'package:todo_app_pro/domain/entities/todo.dart';
import '../providers/todo_list_provider.dart';
import 'package:todo_app_pro/l10n/app_localizations.dart';

/// Un ConsumerWidget est un StatelessWidget capable d'écouter Riverpod
class TodoScreen extends ConsumerWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncTodos = ref.watch(todoListProvider);
    // 1. On s'abonne à l'état actuel du thème (Clair ou Sombre)
    final currentTheme = ref.watch(themeModeNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.appTitle),
        actions: [
          IconButton(
            // 2. On affiche dynamiquement le Soleil ou la Lune
            icon: Icon(
              currentTheme == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () {
              ref.read(themeModeNotifierProvider.notifier).toggleTheme();
            },
          ),
        ],
      ),
      body: asyncTodos.when(
        // Scénario 1 : La base de données est en train de lire le disque
        loading: () => const Center(child: CircularProgressIndicator()),
        // Scénario 2 : Une erreur est survenue (gérée par fpdart plus haut)
        error: (error, stackTrace) => Center(
          child: Text(
            '${AppLocalizations.of(context)!.anErrorOccurred} $error',
          ),
        ),
        // Scénario 3 : Les données sont prêtes !
        data: (todos) {
          if (todos.isEmpty) {
            return Center(
              child: Text(AppLocalizations.of(context)!.noTasksMessage),
            );
          }

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              return ListTile(
                title: Text(todo.title),
                subtitle: Text(todo.description),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        ref.read(todoListProvider.notifier).deleteTodo(todo.id);
                      },
                      icon: Icon(Icons.delete_forever_outlined),
                    ),
                    SizedBox(width: 8),
                    Checkbox(
                      value: todo.isCompleted,
                      onChanged: (value) {
                        // On utilise le Notifier pour déclencher l'action
                        ref.read(todoListProvider.notifier).toggleTodo(todo);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      // À placer à l'intérieur du Scaffold, après le body
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // On prépare les "contrôleurs" qui vont capturer le texte tapé
          final titleController = TextEditingController();
          final descriptionController = TextEditingController();

          // La fameuse fonction qui affiche la pop-up
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text('Nouvelle Tâche'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'Titre'),
                    ),
                    TextField(
                      controller: descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Ferme la boîte sans rien faire
                    },
                    child: const Text('Annuler'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // C'est ici que la magie doit opérer !
                      final newTodo = Todo(
                        id: DateTime.now()
                            .toString(), // On génère un ID unique basique
                        title: titleController.text,
                        description: descriptionController.text,
                        isCompleted: false,
                      );

                      // 1. APPEL AU PROVIDER ICI
                      ref.read(todoListProvider.notifier).addTodo(newTodo);

                      // 2. On ferme la boîte de dialogue après l'ajout
                      Navigator.pop(context);
                    },
                    child: const Text('Ajouter'),
                  ),
                ],
              );
            },
          );
        },
        child: const Text('Ajouter'),
      ),
    );
  }
}
