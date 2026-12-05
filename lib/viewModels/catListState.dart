import 'package:flutter/foundation.dart';
import '../models/catModel.dart';

enum LoadStatus { loading, success, empty, error }

@immutable
class CatListState {
  final LoadStatus status;
  final List<CatModel> cats; // everything from the API (unmodifiable)
  final String query;
  final Set<String> activeFilters;
  final Set<String> skippedIds;
  final String? errorMessage;

  const CatListState({
    this.status = LoadStatus.loading,
    this.cats = const [],
    this.query = '',
    this.activeFilters = const {},
    this.skippedIds = const {},
    this.errorMessage,
  });

  /// Cats after search, filters, and skips are applied.
  List<CatModel> get visibleCats {
    final q = query.trim().toLowerCase();
    return List.unmodifiable(cats.where((c) {
      if (skippedIds.contains(c.id)) return false;
      if (q.isNotEmpty &&
          !c.name.toLowerCase().contains(q) &&
          !(c.origin ?? '').toLowerCase().contains(q)) {
        return false;
      }
      if (activeFilters.contains('hypoallergenic') && !c.hypoallergenic) return false;
      if (activeFilters.contains('indoor') && !c.indoor) return false;
      if (activeFilters.contains('childFriendly') && c.childFriendly < 4) return false;
      if (activeFilters.contains('lowShedding') && c.shedding > 2) return false;
      return true;
    }));
  }

  CatListState copyWith({
    LoadStatus? status,
    List<CatModel>? cats,
    String? query,
    Set<String>? activeFilters,
    Set<String>? skippedIds,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CatListState(
      status: status ?? this.status,
      cats: cats ?? this.cats,
      query: query ?? this.query,
      activeFilters: activeFilters ?? this.activeFilters,
      skippedIds: skippedIds ?? this.skippedIds,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}