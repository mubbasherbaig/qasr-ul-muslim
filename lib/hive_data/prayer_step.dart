import 'package:hive/hive.dart';

part 'prayer_step.g.dart';

@HiveType(typeId: 6)
class PrayerStep {
  @HiveField(0)
  final int stepId;
  @HiveField(1)
  final String titleEn;
  @HiveField(2)
  final String titleUrdu;
  @HiveField(3)
  final String imageUrl;
  @HiveField(4)
  final String arabicText;
  @HiveField(5)
  final String translationUrdu;
  @HiveField(6)
  final String reference;
  @HiveField(7)
  final String explanation;

  PrayerStep({
    required this.stepId,
    required this.titleEn,
    required this.titleUrdu,
    required this.imageUrl,
    required this.arabicText,
    required this.translationUrdu,
    required this.reference,
    required this.explanation,
  });

  factory PrayerStep.fromMap(Map<String, dynamic> data, String docId) {
    return PrayerStep(
      stepId: data["step_id"] is int
          ? data["step_id"]
          : int.tryParse(data["step_id"].toString()) ?? 0,
      titleEn: data["title_en"] ?? "",
      titleUrdu: data["title_urdu"] ?? "",
      imageUrl: data["imageUrl"] ?? "",
      arabicText: data["arabic_text"] ?? "",
      translationUrdu: data["translation_urdu"] ?? "",
      reference: data["reference"] ?? "",
      explanation: data["explanation"] ?? "",
    );
  }
}
