import 'package:flutter/foundation.dart';

import '../models/lesson.dart';
import '../services/storage_service.dart';

// Tüm ekranların ortak kullandığı veri: dersler, sepet, favoriler.
// Bir şey değişince notifyListeners() çağrılır ve dinleyen ekranlar yeniden çizilir.
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  List<Lesson> lessons = [];
  List<Lesson> cart = [];
  Set<int> favoriteIds = {};

  Future<void> loadSaved() async {
    cart = await StorageService.loadCart();
    favoriteIds = await StorageService.loadFavoriteIds();
    notifyListeners();
  }

  int get total => cart.fold<int>(0, (sum, lesson) => sum + lesson.price);

  List<Lesson> get favoriteLessons =>
      lessons.where((lesson) => favoriteIds.contains(lesson.id)).toList();

  bool inCart(Lesson lesson) => cart.any((item) => item.id == lesson.id);

  bool isFavorite(Lesson lesson) => favoriteIds.contains(lesson.id);

  void addToCart(Lesson lesson) {
    if (inCart(lesson)) return;
    cart.add(lesson);
    StorageService.saveCart(cart);
    notifyListeners();
  }

  void removeFromCart(Lesson lesson) {
    cart.removeWhere((item) => item.id == lesson.id);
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
