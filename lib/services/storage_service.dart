import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/cart_item.dart';

class StorageService {
  static const String _cartKey = 'cart';
  static const String _favoritesKey = 'favorites';

  static Future<List<CartItem>> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getStringList(_cartKey) ?? [];
      return raw
          .map((text) =>
              CartItem.fromJson(jsonDecode(text) as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = cart.map((item) => jsonEncode(item.toJson())).toList();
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