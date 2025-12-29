class AyatModel {
  final int numberInSurah;
  final String arab;
  final String translation;

  AyatModel({
    required this.numberInSurah,
    required this.arab,
    required this.translation,
  });

  factory AyatModel.fromJson(Map<String, dynamic> json) {
    return AyatModel(
      numberInSurah: json['number']['inSurah'] ?? 0,
      arab: json['text']['arab'] ?? '',
      translation: json['translation']['id'] ?? '',
    );
  }
}
