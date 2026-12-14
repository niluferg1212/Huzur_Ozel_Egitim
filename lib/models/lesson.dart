import 'staff.dart';

class Lesson {
  final int id;
  final String title;
  final String type;
  final int price;
  final String image;
  final String description;
  final Map<String, String> specs;
  final List<Staff> staff;

  const Lesson({
    required this.id,
    required this.title,
    required this.type,
    required this.price,
    required this.image,
    required this.description,
    required this.specs,
    required this.staff,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    final staffList = (json['staff'] as List<dynamic>? ?? [])
        .map((item) => Staff.fromJson(item as Map<String, dynamic>))
        .toList();

    return Lesson(
      id: json['id'] as int,
      title: json['title'] as String,
      type: json['type'] as String,
      price: (json['price'] as num).toInt(),
      image: json['image'] as String,
      description: json['description'] as String,
      specs: Map<String, String>.from(json['specs'] as Map),
      staff: staffList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'price': price,
      'image': image,
      'description': description,
      'specs': specs,
      'staff': staff.map((person) => person.toJson()).toList(),
    };
  }
}