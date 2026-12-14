import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/lesson.dart';

// Local Storage: sepet ve favoriler telefonda saklanır
class StorageService {
  static const String _cartKey = 'cart';
  static const String _favoritesKey = 'favorites';

  static Future<List<Lesson>> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getStringList(_cartKey) ?? [];
      return raw
          .map((text) =>
              Lesson.fromJson(jsonDecode(text) as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> saveCart(List<Lesson> cart) async {
    final prefs = await SharedPreferences.getInstance();
    // Her dersi JSON metnine çevirip liste olarak yazıyoruz
    final raw = cart.map((lesson) => jsonEncode(lesson.toJson())).toList();
    await prefs.setStringList(_cartKey, raw);
  }

  static Future<Set<int>> loadFavoriteIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getStringList(_favoritesKey) ?? [];
      return raw.map((text) => int.parse(text)).toSet();
    } catch (_) {
      return {};
    }
  }

  static Future<void> saveFavoriteIds(Set<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _favoritesKey,
      ids.map((id) => id.toString()).toList(),
    );
  }
}
