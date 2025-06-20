import 'package:hive/hive.dart';

part 'rabana_dua.g.dart';

@HiveType(typeId: 3)
class RabanaDua {
  @HiveField(0)
  final int id; // ID is an int

  @HiveField(1)
  final String arabic;

  @HiveField(2)
  final String surahNumber;

  @HiveField(3)
  final String englishTranslation;

  @HiveField(4)
  final String urduTranslation;

  RabanaDua({
    required this.id,
    required this.arabic,
    required this.surahNumber,
    required this.englishTranslation,
    required this.urduTranslation,
  });

  /// ✅ Fix: Ensure `id` is converted to `int`
  factory RabanaDua.fromMap(Map<String, dynamic> data) {
    return RabanaDua(
      id: int.tryParse(data["id"].toString()) ?? 0, // Convert safely
      arabic: data["arabic"] ?? "",
      surahNumber: data["surah_number"] ?? "",
      englishTranslation: data["english_translation"] ?? "",
      urduTranslation: data["urdu_translation"] ?? "",
    );
  }

  /// ✅ Fix: Ensure `id` is stored as an `int`
  Map<String, dynamic> toMap() {
    return {
      "id": id is int ? id : int.tryParse(id.toString()) ?? 0, // 🔥 Ensure ID is always an int
      "arabic": arabic,
      "surah_number": surahNumber,
      "english_translation": englishTranslation,
      "urdu_translation": urduTranslation,
    };
  }

}
