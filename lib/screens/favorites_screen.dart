import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../widgets/lesson_image.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final favorites = state.favoriteLessons;

        return Scaffold(
          appBar: AppBar(title: const Text('Favoriler')),
          body: favorites.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                      SizedBox(height: 12),
                      Text('Henüz favori dersiniz yok',
                          style: TextStyle(fontSize: 16)),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: favorites.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final lesson = favorites[index];
                    return Card(
                      child: ListTile(
                        onTap: () => Navigator.pushNamed(context, '/detail',
                            arguments: lesson),
                        leading: SizedBox(
                          width: 56,
                          height: 56,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LessonImage(lesson: lesson, iconSize: 28),
                          ),
                        ),
                        title: Text(lesson.title),
                        subtitle: Text('${lesson.type} · ${lesson.price} ₺'),
                        trailing: IconButton(
                          icon: const Icon(Icons.favorite, color: Colors.red),
                          onPressed: () => state.toggleFavorite(lesson),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
