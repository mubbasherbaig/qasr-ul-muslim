import 'package:hive/hive.dart';

part 'allah_name.g.dart';

@HiveType(typeId: 1)
class AllahName {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String english;

  @HiveField(2)
  final String urdu;

  AllahName({
    required this.name,
    required this.english,
    required this.urdu,
  });

  factory AllahName.fromMap(Map<String, dynamic> data) {
    return AllahName(
      name: data["name"] ?? "",
      english: data["english"] ?? "",
      urdu: data["urdu"] ?? "",
    );
  }
}
