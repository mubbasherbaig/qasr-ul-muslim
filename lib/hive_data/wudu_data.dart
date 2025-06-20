import 'package:hive/hive.dart';

part 'wudu_data.g.dart';

@HiveType(typeId: 8)
class WuduData {
  @HiveField(0)
  final String titleEnglish;

  @HiveField(1)
  final String titleUrdu;

  @HiveField(2)
  final String textEnglish;

  @HiveField(3)
  final String textUrdu;

  @HiveField(4)
  final List<WuduStep> steps;

  @HiveField(5)
  final String reference;

  @HiveField(6)
  final WuduDua? duaBefore;

  @HiveField(7)
  final WuduDua? duaAfter;

  WuduData({
    required this.titleEnglish,
    required this.titleUrdu,
    required this.textEnglish,
    required this.textUrdu,
    required this.steps,
    required this.reference,
    this.duaBefore,
    this.duaAfter,
  });

  factory WuduData.fromMap(Map<String, dynamic> data) {
    return WuduData(
      titleEnglish: data['title_english'] ?? '',
      titleUrdu: data['title_urdu'] ?? '',
      textEnglish: data['text_english'] ?? '',
      textUrdu: data['text_urdu'] ?? '',
      steps: (data['steps'] as List<dynamic>? ?? [])
          .map((e) => WuduStep.fromMap(Map<String, dynamic>.from(e)))
          .toList(),
      reference: data['reference'] ?? '',
      duaBefore: data['dua_before'] != null
          ? WuduDua.fromMap(Map<String, dynamic>.from(data['dua_before']))
          : null,
      duaAfter: data['dua_after'] != null
          ? WuduDua.fromMap(Map<String, dynamic>.from(data['dua_after']))
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title_english': titleEnglish,
      'title_urdu': titleUrdu,
      'text_english': textEnglish,
      'text_urdu': textUrdu,
      'steps': steps.map((e) => e.toMap()).toList(),
      'reference': reference,
      'dua_before': duaBefore?.toMap(),
      'dua_after': duaAfter?.toMap(),
    };
  }
}

@HiveType(typeId: 9)
class WuduStep {
  @HiveField(0)
  final String urdu;

  @HiveField(1)
  final String english;

  WuduStep({required this.urdu, required this.english});

  factory WuduStep.fromMap(Map<String, dynamic> data) {
    return WuduStep(
      urdu: data['urdu'] ?? '',
      english: data['english'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'urdu': urdu,
      'english': english,
    };
  }
}

@HiveType(typeId: 10)
class WuduDua {
  @HiveField(0)
  final String arabic;

  @HiveField(1)
  final String urdu;

  @HiveField(2)
  final String english;

  WuduDua({
    required this.arabic,
    required this.urdu,
    required this.english,
  });

  factory WuduDua.fromMap(Map<String, dynamic> data) {
    return WuduDua(
      arabic: data['arabic'] ?? '',
      urdu: data['urdu'] ?? '',
      english: data['english'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'arabic': arabic,
      'urdu': urdu,
      'english': english,
    };
  }
}
