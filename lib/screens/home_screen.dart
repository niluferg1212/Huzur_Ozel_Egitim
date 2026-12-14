import 'package:flutter/material.dart';

import '../models/lesson.dart';
import '../services/lesson_service.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/huzur_logos.dart';
import '../widgets/lesson_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AppState _state = AppState.instance;

  bool _loading = true;
  bool _fromInternet = false;
  String _query = '';
  String _type = 'Tümü';
  final List<String> _types = ['Tümü', 'Bireysel', 'Grup'];

  @override
  void initState() {
    super.initState();
    _loadLessons();
  }

  Future<void> _loadLessons() async {
    setState(() => _loading = true);
    try {
      final result = await LessonService.fetchLessons();
      if (!mounted) return;
      _state.lessons = result.lessons;
      _fromInternet = result.fromInternet;
    } catch (e) {
      debugPrint('Ders yüklenemedi: $e');
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  List<Lesson> get _filtered {
    return _state.lessons.where((lesson) {
      final matchesType = _type == 'Tümü' || lesson.type == _type;
      final matchesQuery =
          lesson.title.toLowerCase().contains(_query.toLowerCase());
      return matchesType && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        title: const Text(
          'Huzur Özel Eğitim Kurumları Randevu Sistemi',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => Navigator.pushNamed(context, '/favorites'),
          ),
          ListenableBuilder(
            listenable: _state,
            builder: (context, _) {
              return IconButton(
                icon: Badge(
                  label: Text('${_state.cart.length}'),
                  isLabelVisible: _state.cart.isNotEmpty,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                onPressed: () => Navigator.pushNamed(context, '/cart'),
              );
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildSearch(),
                _buildBanner(),
                _buildChips(),
                Expanded(child: _buildGrid()),
              ],
            ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Ders ara...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: (value) => setState(() => _query = value),
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(colors: [huzurNavy, huzurLightBlue]),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Çocuğunuz için doğru destek',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Dersleri inceleyin, randevu için sepete ekleyin.',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Text(
                  _fromInternet
                      ? 'Veri: internetten (GET)'
                      : 'Veri: yerel dosya',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const HuzurLogos(),
        ],
      ),
    );
  }

  Widget _buildChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: _types.map((type) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(type),
              selected: _type == type,
              onSelected: (_) => setState(() => _type = type),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGrid() {
    final lessons = _filtered;
    if (lessons.isEmpty) {
      return const Center(child: Text('Ders bulunamadı'));
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.72,
      ),
      itemCount: lessons.length,
      itemBuilder: (context, index) {
        final lesson = lessons[index];
        return LessonCard(
          lesson: lesson,
          onTap: () =>
              Navigator.pushNamed(context, '/detail', arguments: lesson),
        );
      },
    );
  }
}