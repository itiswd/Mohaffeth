import 'package:hive/hive.dart';

import '../domain/tip.dart';

/// Abstract contract for CRUD operations on [Tip] entities.
abstract class TipRepository {
  Future<List<Tip>> getAll();
  Future<void> add(Tip tip);
  Future<void> update(Tip tip);
  Future<void> delete(int id);
}

class TipRepositoryImpl implements TipRepository {
  TipRepositoryImpl();

  @override
  Future<List<Tip>> getAll() async {
    final box = Hive.box<Tip>('tips');
    return box.values.toList();
  }

  @override
  Future<void> add(Tip tip) async {
    final box = Hive.box<Tip>('tips');
    await box.put(tip.id, tip);
  }

  @override
  Future<void> update(Tip tip) async {
    final box = Hive.box<Tip>('tips');
    await box.put(tip.id, tip);
  }

  @override
  Future<void> delete(int id) async {
    final box = Hive.box<Tip>('tips');
    await box.delete(id);
  }
}
