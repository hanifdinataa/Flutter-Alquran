class SurahModel {
  final int number;
  final String name;
  final String translation;
  final int totalVerses;

  SurahModel({
    required this.number,
    required this.name,
    required this.translation,
    required this.totalVerses,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      number: json['number'] as int,
      name: json['name']['short'] ?? '',
      translation: json['name']['translation']['id'] ?? '',
      totalVerses: json['numberOfVerses'] as int,
    );
  }
}
