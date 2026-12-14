import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../widgets/lesson_image.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Sepet')),
          body: state.cart.isEmpty ? _buildEmpty() : _buildList(context, state),
        );
      },
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text('Sepetiniz boş', style: TextStyle(fontSize: 16)),
          SizedBox(height: 4),
          Text('Dersleri keşfetmeye başlayın',
              style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, AppState state) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.cart.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = state.cart[index];
              final lesson = item.lesson;
              final staffPart =
                  item.staffName.isEmpty ? '' : '${item.staffName} · ';

              return Card(
                child: ListTile(
                  isThreeLine: true,
                  leading: SizedBox(
                    width: 56,
                    height: 56,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LessonImage(lesson: lesson, iconSize: 28),
                    ),
                  ),
                  title: Text(lesson.title),
                  subtitle: Text(
                    'Öğrenci: ${item.studentName}\n$staffPart${lesson.price} ₺',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () => state.removeFromCart(item),
                  ),
                ),
              );
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Toplam',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    Text('${state.total} ₺',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => _submit(context, state),
                    child: const Text('Talep Oluştur'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _submit(BuildContext context, AppState state) {
    final count = state.cart.length;
    state.clearCart();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Talebiniz alındı'),
          content: Text('$count randevu talebiniz iletildi. (Simülasyon)'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Tamam'),
            ),
          ],
        );
      },
    );
  }
}