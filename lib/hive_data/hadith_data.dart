import 'package:hive/hive.dart';

part 'hadith_data.g.dart';

@HiveType(typeId: 7)
class Hadith {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String arabicText;

  @HiveField(2)
  final String urduTranslation;

  @HiveField(3)
  final String reference;

  Hadith({
    required this.title,
    required this.arabicText,
    required this.urduTranslation,
    required this.reference,
  });

  factory Hadith.fromMap(Map<String, dynamic> data) {
    return Hadith(
      // "book" from Firestore → "title" in your model
      title: data['book'] ?? '',

      // "text_arabic" from Firestore → "arabicText"
      arabicText: data['text_arabic'] ?? '',

      // "text_urdu" from Firestore → "urduTranslation"
      urduTranslation: data['text_urdu'] ?? '',

      // "hadith_number" from Firestore → "reference" (as String)
      reference: data['hadith_number']?.toString() ?? '',
    );
  }


  Map<String, dynamic> toMap() {
    return {
      'book': title,
      'text_arabic': arabicText,
      'text_urdu': urduTranslation,
      'hadith_number': reference,
    };
  }
}
