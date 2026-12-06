import 'package:flutter/foundation.dart';
import '../repositories/catRepository.dart';
import 'catListState.dart';

class CatListVM extends ChangeNotifier {
  final CatRepository _repo;
  CatListVM(this._repo);

  CatListState _state = const CatListState();
  CatListState get state => _state;

  void _emit(CatListState next) {
    // Success vs. empty is derived from what is actually visible.
    var s = next;
    if (s.status == LoadStatus.success || s.status == LoadStatus.empty) {
      s = s.copyWith(
        status: s.visibleCats.isEmpty ? LoadStatus.empty : LoadStatus.success,
      );
    }
    _state = s;
    notifyListeners();
  }

  Future<void> load() async {
    _emit(_state.copyWith(status: LoadStatus.loading, clearError: true));
    try {
      final cats = await _repo.getBreeds();
      _emit(_state.copyWith(
        status: LoadStatus.success,
        cats: List.unmodifiable(cats),
      ));
    } catch (e) {
      debugPrint('load failed: $e');
      _emit(_state.copyWith(
        status: LoadStatus.error,
        errorMessage: 'Could not load cats. Check your connection and try again.',
      ));
    }
  }

  void setQuery(String q) => _emit(_state.copyWith(query: q));

  void toggleFilter(String filter) {
    final next = Set<String>.of(_state.activeFilters);
    if (!next.remove(filter)) next.add(filter);
    _emit(_state.copyWith(activeFilters: Set.unmodifiable(next)));
  }

  void skip(String id) {
    _emit(_state.copyWith(skippedIds: {..._state.skippedIds, id}));
  }

  void resetSkipped() => _emit(_state.copyWith(skippedIds: const {}));
}