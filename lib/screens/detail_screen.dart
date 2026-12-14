import 'package:flutter/material.dart';

import '../models/lesson.dart';
import '../state/app_state.dart';
import '../widgets/lesson_image.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Route Arguments: önceki sayfadan gönderilen ders burada alınır
    final lesson = ModalRoute.of(context)!.settings.arguments as Lesson;
    final state = AppState.instance;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final fav = state.isFavorite(lesson);
        final inCart = state.inCart(lesson);

        return Scaffold(
          appBar: AppBar(
            title: Text(lesson.title),
            actions: [
              IconButton(
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                onPressed: () => state.toggleFavorite(lesson),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: LessonImage(lesson: lesson, iconSize: 80),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lesson.title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Chip(label: Text(lesson.type)),
                          Text(
                            '${lesson.price} ₺',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _sectionTitle('Açıklama'),
                      const SizedBox(height: 6),
                      Text(lesson.description),
                      const SizedBox(height: 16),
                      _sectionTitle('Özellikler'),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: lesson.specs.entries
                            .map((entry) => _specBox(entry.key, entry.value))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                onPressed: inCart
                    ? null
                    : () {
                        state.addToCart(lesson);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Sepete eklendi')),
                        );
                      },
                icon: Icon(inCart ? Icons.check : Icons.add_shopping_cart),
                label: Text(inCart ? 'Sepette' : 'Sepete ekle'),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _specBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
