import 'package:flutter/material.dart';

import '../models/lesson.dart';
import '../theme.dart';

// Dersin görselini gösterir. Görsel dosyası yoksa yerine bir ikon çizer.
class LessonImage extends StatelessWidget {
  final Lesson lesson;
  final double iconSize;

  const LessonImage({super.key, required this.lesson, this.iconSize = 48});

  static const Map<int, IconData> _icons = {
    1: Icons.record_voice_over,
    2: Icons.pan_tool,
    3: Icons.extension,
    4: Icons.menu_book,
    5: Icons.hearing,
    6: Icons.accessibility_new,
    7: Icons.child_care,
    8: Icons.toys,
  };

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      lesson.image,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: huzurTint,
          child: Center(
            child: Icon(
              _icons[lesson.id] ?? Icons.school,
              size: iconSize,
              color: huzurNavy,
            ),
          ),
        );
      },
    );
  }
}
