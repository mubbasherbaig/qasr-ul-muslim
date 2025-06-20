// lib/hive_data/rabi_dua.dart
import 'package:hive/hive.dart';

part 'rabi_dua.g.dart';

@HiveType(typeId: 2)
class RabiDua {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String surahNumber;
  @HiveField(2)
  final String arabic;
  @HiveField(3)
  final String urduTranslation;

  RabiDua({
    required this.id,
    required this.surahNumber,
    required this.arabic,
    required this.urduTranslation,
  });

  factory RabiDua.fromMap(Map<String, dynamic> m) => RabiDua(
    id: m['id'] as int,
    surahNumber: m['surah_number'] as String? ?? '',
    arabic: m['arabic'] as String? ?? '',
    urduTranslation: m['urdu_translation'] as String? ?? '',
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'surah_number': surahNumber,
    'arabic': arabic,
    'urdu_translation': urduTranslation,
  };
}
