import 'package:hive_flutter/hive_flutter.dart';
import '../models/character.model.dart';

class CacheService {
  static const _boxName = 'characters';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(CharacterAdapter());
    await Hive.openBox<Character>(_boxName);
  }

  Box<Character> get _box => Hive.box<Character>(_boxName);

  Future<void> saveCharacters(List<Character> characters) async {
    final map = {for (var c in characters) c.id: c};
    await _box.putAll(map);
  }

  List<Character> getAllCached() {
    return _box.values.toList()..sort((a, b) => a.id.compareTo(b.id));
  }

  bool get hasCachedData => _box.isNotEmpty;
}
