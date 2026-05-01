import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../domain/todo_model.dart';

class IsarService {
  late Future<Isar> db;

  IsarService() {
    db = openDB();
  }

  Future<Isar> openDB() async {
    if (Isar.instanceNames.isEmpty) {
      final dir =
          await getApplicationDocumentsDirectory();

      return await Isar.open(
        [TodoSchema],
        directory: dir.path,
      );
    }

    return Future.value(
      Isar.getInstance(),
    );
  }

  Future<void> saveTodo(
    Todo newTodo,
  ) async {
    final isar = await db;

    isar.writeTxnSync<int>(
      () => isar.todos.putSync(newTodo),
    );
  }

  Future<void> updateTodoStatus(
    Id id,
    bool isCompleted,
  ) async {
    final isar = await db;

    final todo =
        await isar.todos.get(id);

    if (todo != null) {
      todo.isCompleted = isCompleted;

      isar.writeTxnSync(
        () => isar.todos.putSync(todo),
      );
    }
  }

  Future<void> deleteTodo(
    Id id,
  ) async {
    final isar = await db;

    isar.writeTxnSync(
      () => isar.todos.deleteSync(id),
    );
  }

  Stream<List<Todo>>
      listenToTodos() async* {
    final isar = await db;

    yield* isar.todos
        .where()
        .watch(
          fireImmediately: true,
        );
  }
}