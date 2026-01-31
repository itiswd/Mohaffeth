import 'package:hive/hive.dart';

import '../domain/student.dart';

/// Abstract repository definition for interacting with stored [Student]s.
abstract class StudentRepository {
  Future<List<Student>> getAll({
    String? search,
    int? minAge,
    int? maxAge,
    String? orderBy,
  });

  Future<Student?> getById(int id);
  Future<void> add(Student student);
  Future<void> update(Student student);
  Future<void> delete(int id);
  Future<void> addSessionLog(int studentId, SessionLog log);
  Future<void> updateImage(
    int studentId, {
    String? imageUrl,
    String? localPath,
  });
}

/// Concrete implementation of [StudentRepository] using Isar as the
/// underlying persistence layer.
class StudentRepositoryImpl implements StudentRepository {
  StudentRepositoryImpl();

  @override
  Future<List<Student>> getAll({
    String? search,
    int? minAge,
    int? maxAge,
    String? orderBy,
  }) async {
    final box = Hive.box<Student>('students');
    var students = box.values.toList();
    if (search != null && search.isNotEmpty) {
      students = students.where((s) => s.name.contains(search)).toList();
    }
    if (minAge != null) {
      students = students.where((s) => s.age >= minAge).toList();
    }
    if (maxAge != null) {
      students = students.where((s) => s.age <= maxAge).toList();
    }
    if (orderBy != null && orderBy.isNotEmpty) {
      final isDesc = orderBy.startsWith('-');
      final key = isDesc ? orderBy.substring(1) : orderBy;
      students.sort((a, b) {
        int cmp;
        switch (key) {
          case 'name':
            cmp = a.name.compareTo(b.name);
            break;
          case 'age':
            cmp = a.age.compareTo(b.age);
            break;
          case 'lastFollowUp':
            cmp = (a.lastFollowUp ?? DateTime(1970)).compareTo(
              b.lastFollowUp ?? DateTime(1970),
            );
            break;
          default:
            cmp = 0;
        }
        return isDesc ? -cmp : cmp;
      });
    }
    return students;
  }

  @override
  Future<Student?> getById(int id) async {
    final box = Hive.box<Student>('students');
    return box.get(id);
  }

  @override
  Future<void> add(Student student) async {
    final box = Hive.box<Student>('students');
    await box.put(student.id, student);
  }

  @override
  Future<void> update(Student student) async {
    final box = Hive.box<Student>('students');
    await box.put(student.id, student);
  }

  @override
  Future<void> delete(int id) async {
    final box = Hive.box<Student>('students');
    await box.delete(id);
  }

  @override
  Future<void> addSessionLog(int studentId, SessionLog log) async {
    final box = Hive.box<Student>('students');
    final student = box.get(studentId);
    if (student != null) {
      student.sessionLogs.add(log);
      student.lastFollowUp = log.date;
      await box.put(student.id, student);
    }
  }

  @override
  Future<void> updateImage(
    int studentId, {
    String? imageUrl,
    String? localPath,
  }) async {
    final box = Hive.box<Student>('students');
    final student = box.get(studentId);
    if (student != null) {
      student.imageUrl = imageUrl;
      student.localImagePath = localPath;
      await box.put(student.id, student);
    }
  }
}
