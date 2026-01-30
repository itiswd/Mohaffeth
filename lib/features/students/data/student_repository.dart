import 'package:isar/isar.dart';

import '../domain/student.dart';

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

    if (orderBy != null && orderBy.isNotEmpty) {
      final isDesc = orderBy.startsWith('-');
      final key = isDesc ? orderBy.substring(1) : orderBy;

      switch (key) {
        case 'name':
          finalQuery = isDesc
              ? (filterQuery).sortByNameDesc()
              : (filterQuery).sortByName();
          break;
        case 'age':
          finalQuery = isDesc
              ? (filterQuery).sortByAgeDesc()
              : (filterQuery).sortByAge();
          break;
        case 'lastFollowUp':
          finalQuery = isDesc
              ? (filterQuery).sortByLastFollowUpDesc()
              : (filterQuery).sortByLastFollowUp();
          break;
        case 'memorizedUntil':
          finalQuery = isDesc
              ? (filterQuery).sortByMemorizedUntilDesc()
              : (filterQuery).sortByMemorizedUntil();
          break;
        case 'reviewedUntil':
          finalQuery = isDesc
              ? (filterQuery).sortByReviewedUntilDesc()
              : (filterQuery).sortByReviewedUntil();
          break;
        default:
          finalQuery =
              filterQuery as QueryBuilder<Student, Student, QAfterSortBy>;
      }
    } else {
      finalQuery = filterQuery as QueryBuilder<Student, Student, QAfterSortBy>;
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
