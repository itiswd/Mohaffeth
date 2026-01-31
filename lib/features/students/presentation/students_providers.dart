import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import '../data/student_repository.dart';
import '../domain/student.dart';

/// Provider exposing the global Isar instance. This is overridden at
/// application initialization time in [app/app.dart].
final isarProvider = Provider<Isar>((ref) => throw UnimplementedError());

/// Provider for the concrete [StudentRepository] implementation.
final studentRepositoryProvider = Provider<StudentRepository>((ref) {
  final isar = ref.watch(isarProvider);
  return StudentRepositoryImpl(isar);
});

/// State notifier responsible for loading, adding, updating and deleting
/// students. It exposes an [AsyncValue] list of students.
class StudentsNotifier extends StateNotifier<AsyncValue<List<Student>>> {
  final StudentRepository repo;
  StudentsNotifier(this.repo) : super(const AsyncValue.loading()) {
    load();
  }

  /// Reload all students from the repository.
  Future<void> load() async {
    state = const AsyncValue.loading();
    try {
      final students = await repo.getAll();
      state = AsyncValue.data(students);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> add(Student student) async {
    await repo.add(student);
    await load();
  }

  Future<void> update(Student student) async {
    await repo.update(student);
    await load();
  }

  Future<void> delete(int id) async {
    await repo.delete(id);
    await load();
  }
}

/// Global provider exposing the [StudentsNotifier].
final studentsNotifierProvider =
    StateNotifierProvider<StudentsNotifier, AsyncValue<List<Student>>>((ref) {
  final repo = ref.watch(studentRepositoryProvider);
  return StudentsNotifier(repo);
});