import 'package:hive/hive.dart';

part 'quranic_word.g.dart';

@HiveType(typeId: 11)
class QuranicWord {
  @HiveField(0)
  final String urduheading;

  @HiveField(1)
  final String engheading;

  @HiveField(2)
  final String subheading;

  @HiveField(3)
  final String n;

  @HiveField(4)
  final String name;

  @HiveField(5)
  final String urdu;

  @HiveField(6)
  final String eng;

  @HiveField(7)
  final String g;

  @HiveField(8)
  final String? listName; // For level 3 active_passive structure

  QuranicWord({
    required this.urduheading,
    required this.engheading,
    required this.subheading,
    required this.n,
    required this.name,
    required this.urdu,
    required this.eng,
    required this.g,
    this.listName,
  });

  factory QuranicWord.fromMap(Map<String, dynamic> data) {
    return QuranicWord(
      urduheading: data['urduheading'] ?? '',
      engheading: data['engheading'] ?? '',
      subheading: data['subheading'] ?? '',
      n: data['n']?.toString() ?? '',
      name: data['name'] ?? '',
      urdu: data['urdu'] ?? '',
      eng: data['eng'] ?? '',
      g: data['g'] ?? '',
      listName: data['list_name'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'urduheading': urduheading,
      'engheading': engheading,
      'subheading': subheading,
      'n': n,
      'name': name,
      'urdu': urdu,
      'eng': eng,
      'g': g,
      if (listName != null) 'list_name': listName,
    };
  }
}