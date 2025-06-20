import 'package:hive/hive.dart';

part 'dua_item.g.dart';

@HiveType(typeId: 5)
class DuaItem {
  @HiveField(0)
  final String arabic;
  @HiveField(1)
  final String urdu;
  @HiveField(2)
  final String category;
  @HiveField(3)
  final String englishTranslation;

  DuaItem({
    required this.arabic,
    required this.urdu,
    required this.category,
    required this.englishTranslation,
  });

  factory DuaItem.fromMap(Map<String, dynamic> data, String category) {
    return DuaItem(
      arabic: data["arabic"]?.toString() ?? "",
      urdu: data["urdu_translation"]?.toString() ?? "",
      category: category,
      englishTranslation: data["english_translation"]?.toString() ?? "",
    );
  }
}
