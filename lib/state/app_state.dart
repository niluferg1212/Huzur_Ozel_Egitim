import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/lesson.dart';
import '../services/storage_service.dart';

class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  List<Lesson> lessons = [];
  List<CartItem> cart = [];
  Set<int> favoriteIds = {};

  Future<void> loadSaved() async {
    cart = await StorageService.loadCart();
    favoriteIds = await StorageService.loadFavoriteIds();
    notifyListeners();
  }

  int get total => cart.fold<int>(0, (sum, item) => sum + item.lesson.price);

  List<Lesson> get favoriteLessons =>
      lessons.where((lesson) => favoriteIds.contains(lesson.id)).toList();

  bool isFavorite(Lesson lesson) => favoriteIds.contains(lesson.id);

  bool addToCart(CartItem item) {
    final exists = cart.any((other) =>
        other.lesson.id == item.lesson.id &&
        other.staffName == item.staffName &&
        other.studentName.toLowerCase() == item.studentName.toLowerCase());
    if (exists) return false;

    cart.add(item);
    StorageService.saveCart(cart);
    notifyListeners();
    return true;
  }

  void removeFromCart(CartItem item) {
    cart.remove(item);
    StorageService.saveCart(cart);
    notifyListeners();
  }

  void clearCart() {
    cart = [];
    StorageService.saveCart(cart);
    notifyListeners();
  }

  void toggleFavorite(Lesson lesson) {
    if (!favoriteIds.remove(lesson.id)) {
      favoriteIds.add(lesson.id);
    }
    StorageService.saveFavoriteIds(favoriteIds);
    notifyListeners();
  }
}