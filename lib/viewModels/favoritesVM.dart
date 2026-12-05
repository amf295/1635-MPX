import 'package:flutter/foundation.dart';
import '../storage/favoritesStore.dart';

class FavoritesVM extends ChangeNotifier {
  final FavoritesStore _store;
  FavoritesVM(this._store);

  Set<String> _ids = const {};
  Set<String> get ids => _ids; // unmodifiable

  bool _loaded = false;
  bool get loaded => _loaded;

  bool isFavorite(String id) => _ids.contains(id);

  Future<void> load() async {
    _ids = Set.unmodifiable(await _store.readIds());
    _loaded = true;
    notifyListeners();
  }

  Future<void> toggle(String id) async {
    final next = Set<String>.of(_ids);
    if (!next.remove(id)) next.add(id);
    _ids = Set.unmodifiable(next);
    notifyListeners();
    await _store.writeIds(_ids);
  }
}