import 'dart:ui';

import 'package:quranic_words/constants.dart';

class QuranicTopics {
  String topic;
  String eng;
  Color color;

  QuranicTopics({required this.topic, required this.color, required this.eng});
}

List<QuranicTopics> quranTopics = [
  QuranicTopics(
      topic: 'اسماء اشارہ', color: red, eng: 'Demonstrative Pronouns'),
  QuranicTopics(topic: 'ضمائر', color: yellow, eng: 'Pronouns'),
  QuranicTopics(
      topic: 'اسماء موصولہ', color: torquise, eng: 'Relative Pronouns'),
  QuranicTopics(topic: 'حروف جارہ', color: orange, eng: 'Prepositions'),
  QuranicTopics(
      topic: 'حروف جارہ + ضمائر',
      color: darkGreen,
      eng: 'Prepositions + pronouns'),
  //////
  QuranicTopics(
      topic: 'حروف جارہ + مَا', color: red, eng: 'Prepositions + Maa'),
  QuranicTopics(topic: 'حروف الْعَطف', color: yellow, eng: 'Conjunctions'),
  QuranicTopics(topic: 'ظروف المکان', color: torquise, eng: 'Adverbs of Place'),
  QuranicTopics(topic: 'ظروف الزَّمَان', color: orange, eng: 'Adverbs of Time'),
  QuranicTopics(topic: 'حروف نفی', color: darkGreen, eng: 'Negative words'),
  QuranicTopics(topic: 'اسماء استفہام', color: red, eng: 'Interogative Nouns'),
  QuranicTopics(
      topic: 'اسماء استفہام + حروف جارہ',
      color: yellow,
      eng: 'Interogative Nouns + prepositions'),
  QuranicTopics(
      topic: 'حروف مشبہ بالفعل', color: torquise, eng: 'Conditional Words'),

  // QuranicTopics(topic: 'صفات', color: orange, eng: 'Adjectives'),

  QuranicTopics(topic: 'متفرق حروف', color: darkGreen, eng: 'Separated Words'),
  QuranicTopics(topic: 'مرکب اضافی', color: red, eng: 'Fragment : Idhafi'),
  QuranicTopics(topic: 'مرکب اشاری', color: yellow, eng: 'Fragment : Ishari'),
  QuranicTopics(topic: 'مرکب جاری', color: torquise, eng: 'Fragment : Jarri'),
  QuranicTopics(
      topic: 'مرکب توصیفی', color: orange, eng: 'Fragment : Tauseefi'),
  QuranicTopics(
      topic: 'متفرق جملے', color: darkGreen, eng: 'Different Sentences'),
];

class QuranicTopicsTwo {
  String topic;
  String eng;
  Color color;

  QuranicTopicsTwo(
      {required this.topic, required this.color, required this.eng});
}

List<QuranicTopicsTwo> twoTopics = [
  QuranicTopicsTwo(topic: 'رنگوں کے نام', color: red, eng: 'Names of Colors'),
  QuranicTopicsTwo(
      topic: 'پھلوں کے نام', color: yellow, eng: 'Names of Fruits'),
  QuranicTopicsTwo(
      topic: 'سبزیوں کے نام', color: torquise, eng: 'Names of Vegetables'),
  QuranicTopicsTwo(topic: 'آگ کے نام', color: orange, eng: 'Name of Fire'),
  QuranicTopicsTwo(
      topic: 'جنت کے نام', color: darkGreen, eng: 'Names of Jannah'),
  QuranicTopicsTwo(
      topic: 'جانوروں کے نام', color: red, eng: 'Names of Animals'),
  ////
  QuranicTopicsTwo(
      topic: 'جسم کے حصّوں کے نام', color: yellow, eng: 'Names of Body Parts'),
  QuranicTopicsTwo(
      topic: 'رشتےدراوں کے نام', color: torquise, eng: 'Names of Relatives'),
  QuranicTopicsTwo(topic: 'اعمال کے نام', color: orange, eng: 'Names of Deeds'),
  QuranicTopicsTwo(
      topic: 'نعمتوں کے نام', color: darkGreen, eng: 'Names of Blessings'),
  QuranicTopicsTwo(
      topic: 'اللہ تعالٰی کی صفات', color: red, eng: 'Attributes of Allah'),
  // QuranicTopicsTwo(
  //     topic: 'نبی ﷺ کی صفات',
  //     color: yellow,
  //     eng: 'Attributes of Mohammad (SAW)'),

  QuranicTopicsTwo(topic: 'صفات', color: orange, eng: 'Adjectives'),
  QuranicTopicsTwo(topic: 'نشانیاں', color: orange, eng: 'Signs'),
];

class QuranicTopicsThree {
  String topic;
  String eng;
  Color color;

  QuranicTopicsThree(
      {required this.topic, required this.color, required this.eng});
}

List<QuranicTopicsThree> threeTopics = [
  QuranicTopicsThree(topic: 'ابواب ثلاثی مجرّد', color: red, eng: 'Patterns'),
  QuranicTopicsThree(topic: 'فعل ماضی', color: yellow, eng: 'Past tense'),
  QuranicTopicsThree(
      topic: 'فعل مضارع', color: torquise, eng: 'Present/Future tense'),
  QuranicTopicsThree(
      topic: 'ابواب ثلاثی مزید فیہ', color: orange, eng: 'Verb patterns'),
  QuranicTopicsThree(topic: 'مثال واوی/ یائی', color: darkGreen, eng: ' '),
  QuranicTopicsThree(topic: 'اجوف واوی/یائی', color: red, eng: ' '),
  ////
  QuranicTopicsThree(
      topic: 'فعل ماضی (معروف)', color: yellow, eng: 'Past tense (Active)'),
  QuranicTopicsThree(
      topic: 'فعل ماضی (مجہول)', color: torquise, eng: 'Past tense (Passive)'),
  QuranicTopicsThree(
      topic: 'فعل مضارع (معروف)',
      color: orange,
      eng: 'Present/future (Active)'),
  QuranicTopicsThree(
      topic: 'فعل مضارع (مجہول)',
      color: darkGreen,
      eng: 'Present/future (Passive)'),
];
