import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme.dart';
import '../widgets/lesson_image.dart';
import '../widgets/student_name_dialog.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final AppState _state = AppState.instance;
  int _staffIndex = 0;

  Future<void> _addToCart(Lesson lesson) async {
    final studentName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => const StudentNameDialog(),
    );
    if (studentName == null || !mounted) return;

    final staffName = lesson.staff.isEmpty ? '' : lesson.staff[_staffIndex].name;
    final added = _state.addToCart(
      CartItem(
        lesson: lesson,
        staffName: staffName,
        studentName: studentName,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(added ? 'Sepete eklendi' : 'Bu randevu zaten sepette'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lesson = ModalRoute.of(context)!.settings.arguments as Lesson;

    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final fav = _state.isFavorite(lesson);

        return Scaffold(
          appBar: AppBar(
            title: Text(lesson.title),
            actions: [
              IconButton(
                icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                onPressed: () => _state.toggleFavorite(lesson),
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
                      if (lesson.staff.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        _sectionTitle('Öğretmen / Uzman'),
                        const SizedBox(height: 8),
                        for (int i = 0; i < lesson.staff.length; i++)
                          _staffTile(lesson, i),
                      ],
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
                onPressed: () => _addToCart(lesson),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Sepete ekle'),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _staffTile(Lesson lesson, int index) {
    final person = lesson.staff[index];
    final selected = index == _staffIndex;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? huzurNavy : Colors.transparent,
          width: 2,
        ),
      ),
      child: ListTile(
        onTap: () => setState(() => _staffIndex = index),
        leading: const CircleAvatar(
          backgroundColor: huzurTint,
          child: Icon(Icons.person, color: huzurNavy),
        ),
        title: Text(person.name),
        subtitle: Text(person.role),
        trailing: Icon(
          selected ? Icons.check_circle : Icons.circle_outlined,
          color: selected ? huzurNavy : Colors.grey,
        ),
      ),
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