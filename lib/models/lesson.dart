class Lesson {
  final int id;
  final String title;
  final String type; // "Bireysel" veya "Grup"
  final int price;
  final String image;
  final String description;
  final Map<String, String> specs; // Süre, Yaş, Kişi gibi özellikler

  const Lesson({
    required this.id,
    required this.title,
    required this.type,
    required this.price,
    required this.image,
    required this.description,
    required this.specs,
  });

  // JSON (Map) -> Lesson nesnesi
  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as int,
      title: json['title'] as String,
      type: json['type'] as String,
      price: (json['price'] as num).toInt(),
      image: json['image'] as String,
      description: json['description'] as String,
      specs: Map<String, String>.from(json['specs'] as Map),
    );
  }

  // Lesson nesnesi -> JSON (Map). Sepeti telefonda saklarken kullanılır.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'price': price,
      'image': image,
      'description': description,
      'specs': specs,
    };
  }
}
