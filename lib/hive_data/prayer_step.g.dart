// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_step.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PrayerStepAdapter extends TypeAdapter<PrayerStep> {
  @override
  final int typeId = 6;

  @override
  PrayerStep read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PrayerStep(
      stepId: fields[0] as int,
      titleEn: fields[1] as String,
      titleUrdu: fields[2] as String,
      imageUrl: fields[3] as String,
      arabicText: fields[4] as String,
      translationUrdu: fields[5] as String,
      reference: fields[6] as String,
      explanation: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PrayerStep obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.stepId)
      ..writeByte(1)
      ..write(obj.titleEn)
      ..writeByte(2)
      ..write(obj.titleUrdu)
      ..writeByte(3)
      ..write(obj.imageUrl)
      ..writeByte(4)
      ..write(obj.arabicText)
      ..writeByte(5)
      ..write(obj.translationUrdu)
      ..writeByte(6)
      ..write(obj.reference)
      ..writeByte(7)
      ..write(obj.explanation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrayerStepAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
