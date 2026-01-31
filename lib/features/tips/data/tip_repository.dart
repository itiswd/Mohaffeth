import 'package:isar/isar.dart';

import '../domain/tip.dart';

/// Abstract contract for CRUD operations on [Tip] entities.
abstract class TipRepository {
  Future<List<Tip>> getAll();
  Future<void> add(Tip tip);
  Future<void> update(Tip tip);
  Future<void> delete(int id);
}

/// Concrete [TipRepository] backed by Isar.
class TipRepositoryImpl implements TipRepository {
  final Isar isar;
  TipRepositoryImpl(this.isar);

  @override
  Future<List<Tip>> getAll() async {
    return await isar.tips.where().findAll();
  }

  @override
  Future<void> add(Tip tip) async {
    await isar.writeTxn(() async => await isar.tips.put(tip));
  }

  @override
  Future<void> update(Tip tip) async {
    await isar.writeTxn(() async => await isar.tips.put(tip));
  }

  @override
  Future<void> delete(int id) async {
    await isar.writeTxn(() async => await isar.tips.delete(id));
  }
}