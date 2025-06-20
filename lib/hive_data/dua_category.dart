import 'package:hive/hive.dart';

part 'dua_category.g.dart';

@HiveType(typeId: 4)
class DuaCategory {
  @HiveField(0)
  final String category;

  DuaCategory({required this.category});

  factory DuaCategory.fromMap(Map<String, dynamic> data) {
    return DuaCategory(
      category: data["category"] ?? "",
    );
  }
}
