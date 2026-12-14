import 'lesson.dart';

class CartItem {
  final Lesson lesson;
  final String staffName;
  final String studentName;

  const CartItem({
    required this.lesson,
    required this.staffName,
    required this.studentName,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      lesson: Lesson.fromJson(json['lesson'] as Map<String, dynamic>),
      staffName: json['staffName'] as String,
      studentName: json['studentName'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lesson': lesson.toJson(),
      'staffName': staffName,
      'studentName': studentName,
    };
  }
}