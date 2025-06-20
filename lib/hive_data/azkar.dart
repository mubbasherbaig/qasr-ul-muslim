import 'package:hive/hive.dart';

part 'azkar.g.dart';

@HiveType(typeId: 0)
class Azkar {
  @HiveField(0)
  final String arabic;

  @HiveField(1)
  final String english;

  @HiveField(2)
  final String urdu;

  @HiveField(3)
  final String repeats; // repeats is a String

  Azkar({
    required this.arabic,
    required this.english,
    required this.urdu,
    required this.repeats,
  });

  factory Azkar.fromMap(Map<String, dynamic> data) {
    return Azkar(
      arabic: data["arabic"] ?? "",
      english: data["english"] ?? "",
      urdu: data["urdu"] ?? "",
      repeats: data["repeats"]?.toString() ?? "",
    );
  }
}
