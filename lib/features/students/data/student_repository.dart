import 'package:isar/isar.dart';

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
  final Isar isar;

  StudentRepositoryImpl(this.isar);

  @override
  Future<List<Student>> getAll({
    String? search,
    int? minAge,
    int? maxAge,
    String? orderBy,
  }) async {
    var query = isar.students.filter();
    if (search != null && search.isNotEmpty) {
      query = query.nameContains(search);
    }
    if (minAge != null) {
      query = query.ageGreaterThan(minAge - 1);
    }
    if (maxAge != null) {
      query = query.ageLessThan(maxAge + 1);
    }
    QueryBuilder<Student, Student, QFilterCondition> filterQuery = query;
    QueryBuilder<Student, Student, QAfterSortBy> finalQuery;
    // تحويل filterQuery إلى QSortBy
    var sortQuery = filterQuery as QueryBuilder<Student, Student, QSortBy>;
    if (orderBy != null && orderBy.isNotEmpty) {
      final isDesc = orderBy.startsWith('-');
      final key = isDesc ? orderBy.substring(1) : orderBy;
      switch (key) {
        case 'name':
          finalQuery = isDesc
              ? sortQuery.sortByNameDesc()
              : sortQuery.sortByName();
          break;
        case 'age':
          finalQuery = isDesc
              ? sortQuery.sortByAgeDesc()
              : sortQuery.sortByAge();
          break;
        case 'lastFollowUp':
          finalQuery = isDesc
              ? sortQuery.sortByLastFollowUpDesc()
              : sortQuery.sortByLastFollowUp();
          break;
        case 'memorizedUntil':
          finalQuery = isDesc
              ? sortQuery.sortByMemorizedUntilDesc()
              : sortQuery.sortByMemorizedUntil();
          break;
        case 'reviewedUntil':
          finalQuery = isDesc
              ? sortQuery.sortByReviewedUntilDesc()
              : sortQuery.sortByReviewedUntil();
          break;
        default:
          finalQuery =
              sortQuery as QueryBuilder<Student, Student, QAfterSortBy>;
      }
    } else {
      finalQuery = sortQuery as QueryBuilder<Student, Student, QAfterSortBy>;
    }
    final results = await finalQuery.findAll();
    return results;
  }

  @override
  Future<Student?> getById(int id) => isar.students.get(id);

  @override
  Future<void> add(Student student) async {
    await isar.writeTxn(() async => await isar.students.put(student));
  }

  @override
  Future<void> update(Student student) async {
    await isar.writeTxn(() async => await isar.students.put(student));
  }

  @override
  Future<void> delete(int id) async {
    await isar.writeTxn(() async => await isar.students.delete(id));
  }

  @override
  Future<void> addSessionLog(int studentId, SessionLog log) async {
    final student = await getById(studentId);
    if (student != null) {
      student.sessionLogs.add(log);
      student.lastFollowUp = log.date;
      await update(student);
    }
  }

  @override
  Future<void> updateImage(
    int studentId, {
    String? imageUrl,
    String? localPath,
  }) async {
    final student = await getById(studentId);
    if (student != null) {
      student.imageUrl = imageUrl;
      student.localImagePath = localPath;
      await update(student);
    }
  }
}
