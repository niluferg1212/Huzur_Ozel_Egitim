import 'package:flutter/material.dart';

import 'screens/cart_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/home_screen.dart';
import 'state/app_state.dart';
import 'theme.dart';

Future<void> main() async {
  // shared_preferences kullanmadan önce Flutter motoru hazır olmalı
  WidgetsFlutterBinding.ensureInitialized();
  // Telefonda saklanan sepet ve favorileri uygulama açılırken yükle
  await AppState.instance.loadSaved();
  runApp(const HuzurApp());
}

class HuzurApp extends StatelessWidget {
  const HuzurApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Huzur Özel Eğitim Kurumları Randevu Sistemi',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      // Named routes: sayfaların adresleri
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/detail': (context) => const DetailScreen(),
        '/cart': (context) => const CartScreen(),
        '/favorites': (context) => const FavoritesScreen(),
      },
    );
  }
}
