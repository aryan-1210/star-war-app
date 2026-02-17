class Character {
  final String name;
  final String heightCm;
  final String massKg;
  final String birthYear;
  final List<String> films;
  final DateTime createdAt;
  final String gender;
  final String hairColor;
  final String eyeColor;

  const Character({
    required this.name,
    required this.heightCm,
    required this.massKg,
    required this.birthYear,
    required this.films,
    required this.createdAt,
    required this.gender,
    required this.hairColor,
    required this.eyeColor,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'] as String? ?? 'Unknown',
      heightCm: json['height'] as String? ?? '0',
      massKg: json['mass'] as String? ?? '0',
      birthYear: json['birth_year'] as String? ?? 'Unknown',
      films: (json['films'] as List<dynamic>? ?? []).cast<String>(),
      createdAt: DateTime.tryParse(json['created'] as String? ?? '') ?? DateTime.now(),
      gender: json['gender'] as String? ?? 'n/a',
      hairColor: json['hair_color'] as String? ?? 'Unknown',
      eyeColor: json['eye_color'] as String? ?? 'Unknown',
    );
  }

  double get heightMeters => (double.tryParse(heightCm) ?? 0) / 100;
  String get filmCount => films.length.toString();
}