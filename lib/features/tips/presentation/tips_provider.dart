import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mohafeth/features/students/presentation/students_providers.dart';

// ...existing code...
import '../data/tip_repository.dart';
import '../domain/tip.dart';

/// Provider for the [TipRepository].
final tipRepositoryProvider = Provider<TipRepository>((ref) {
  final isar = ref.watch(isarProvider);
  return TipRepositoryImpl(isar);
});

/// State notifier responsible for managing the list of tips. It loads all tips
/// on initialization and exposes operations to add, update and delete tips.
class TipsNotifier extends StateNotifier<AsyncValue<List<Tip>>> {
  final TipRepository repo;
  TipsNotifier(this.repo) : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    state = const AsyncValue.loading();
    try {
      final tips = await repo.getAll();
      state = AsyncValue.data(tips);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> add(Tip tip) async {
    await repo.add(tip);
    await load();
  }

  Future<void> update(Tip tip) async {
    await repo.update(tip);
    await load();
  }

  Future<void> delete(int id) async {
    await repo.delete(id);
    await load();
  }
}

/// Global provider exposing the [TipsNotifier].
final tipsNotifierProvider =
    StateNotifierProvider<TipsNotifier, AsyncValue<List<Tip>>>((ref) {
      final repo = ref.watch(tipRepositoryProvider);
      return TipsNotifier(repo);
    });
