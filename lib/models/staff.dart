class Staff {
  final String name;
  final String role;

  const Staff({required this.name, required this.role});

  factory Staff.fromJson(Map<String, dynamic> json) {
    return Staff(
      name: json['name'] as String,
      role: json['role'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'role': role};
  }
}