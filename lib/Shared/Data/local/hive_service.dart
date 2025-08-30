import 'package:hive_flutter/hive_flutter.dart';
import '../../model/character_model.dart';

class HiveService {
  static const String _favoritesBoxName = 'favorites';
  static Box<CharacterModel>? _favoritesBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(CharacterModelAdapter());
    _favoritesBox = await Hive.openBox<CharacterModel>(_favoritesBoxName);
  }

  static Future<void> addToFavorites(CharacterModel character) async {
    await _favoritesBox?.put(character.id, character);
  }

  static Future<void> removeFromFavorites(int characterId) async {
    await _favoritesBox?.delete(characterId);
  }

  static bool isFavorite(int characterId) {
    return _favoritesBox?.containsKey(characterId) ?? false;
  }

  static List<CharacterModel> getAllFavorites() {
    return _favoritesBox?.values.toList() ?? [];
  }

  static Future<void> clearAllFavorites() async {
    await _favoritesBox?.clear();
  }

  static Future<void> close() async {
    await _favoritesBox?.close();
  }
}
