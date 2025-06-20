// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hadith_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HadithAdapter extends TypeAdapter<Hadith> {
  @override
  final int typeId = 7;

  @override
  Hadith read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Hadith(
      title: fields[0] as String,
      arabicText: fields[1] as String,
      urduTranslation: fields[2] as String,
      reference: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Hadith obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.arabicText)
      ..writeByte(2)
      ..write(obj.urduTranslation)
      ..writeByte(3)
      ..write(obj.reference);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HadithAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
