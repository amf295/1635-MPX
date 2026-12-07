import 'package:flutter/foundation.dart';
import '../models/catModel.dart';

enum LoadStatus { loading, success, empty, error }

@immutable
class CatListState {
  final LoadStatus status;
  final List<CatModel> cats; // everything from the API (unmodifiable)
  final Set<String> skippedIds;
  final String? errorMessage;

  const CatListState({
    this.status = LoadStatus.loading,
    this.cats = const [],
    this.skippedIds = const {},
    this.errorMessage,
  });

  /// Cats that have not been skipped.
  List<CatModel> get visibleCats =>
      List.unmodifiable(cats.where((c) => !skippedIds.contains(c.id)));

  /// Cats to swipe: not skipped, has a photo, not already liked.
  List<CatModel> deckFor(Set<String> favoriteIds) => List.unmodifiable(
      visibleCats.where((c) => c.imageUrl != null && !favoriteIds.contains(c.id)));

  /// Liked cats, in the order the API returned them.
  List<CatModel> favoritesFor(Set<String> favoriteIds) =>
      List.unmodifiable(cats.where((c) => favoriteIds.contains(c.id)));

  CatListState copyWith({
    LoadStatus? status,
    List<CatModel>? cats,
    Set<String>? skippedIds,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CatListState(
      status: status ?? this.status,
      cats: cats ?? this.cats,
      skippedIds: skippedIds ?? this.skippedIds,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}