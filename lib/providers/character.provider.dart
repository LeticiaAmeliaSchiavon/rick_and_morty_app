import 'package:flutter/material.dart';
import '../models/character.model.dart';
import '../services/api.service.dart';
import '../services/cache.service.dart';

enum ViewMode { list, grid }

class CharacterProvider extends ChangeNotifier {
  final _api = ApiService();
  final _cache = CacheService();

  List<Character> _all = [];
  String _query = '';
  int _page = 1;
  bool _hasMore = true;
  bool _loading = false;
  ViewMode viewMode = ViewMode.list;

  List<Character> get characters {
    if (_query.isEmpty) return _all;
    final q = _query.toLowerCase();
    return _all
        .where(
          (c) =>
              c.name.toLowerCase().contains(q) ||
              c.id.toString() == _query.trim(),
        )
        .toList();
  }

  bool get isLoading => _loading;
  bool get hasMore => _hasMore;
  String get query => _query;

  Future<void> init() async {
    if (_cache.hasCachedData) {
      _all = _cache.getAllCached();
      notifyListeners();
    }
    await loadMore();
  }

  Future<void> loadMore() async {
    if (_loading || !_hasMore) return;
    _loading = true;
    notifyListeners();

    try {
      final result = await _api.fetchCharacters(_page);
      final fetched = result['characters'] as List<Character>;
      _hasMore = result['hasNextPage'] as bool;

      final ids = _all.map((c) => c.id).toSet();
      final newOnes = fetched.where((c) => !ids.contains(c.id)).toList();
      _all.addAll(newOnes);
      _page++;

      await _cache.saveCharacters(newOnes);
    } catch (_) {}

    _loading = false;
    notifyListeners();
  }

  void setQuery(String q) {
    _query = q;
    notifyListeners();
  }

  void toggleViewMode() {
    viewMode = viewMode == ViewMode.list ? ViewMode.grid : ViewMode.list;
    notifyListeners();
  }
}
