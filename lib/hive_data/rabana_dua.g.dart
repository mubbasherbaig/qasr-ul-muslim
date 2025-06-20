// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rabana_dua.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RabanaDuaAdapter extends TypeAdapter<RabanaDua> {
  @override
  final int typeId = 3;

  @override
  RabanaDua read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RabanaDua(
      id: fields[0] as int,
      arabic: fields[1] as String,
      surahNumber: fields[2] as String,
      englishTranslation: fields[3] as String,
      urduTranslation: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RabanaDua obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.arabic)
      ..writeByte(2)
      ..write(obj.surahNumber)
      ..writeByte(3)
      ..write(obj.englishTranslation)
      ..writeByte(4)
      ..write(obj.urduTranslation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RabanaDuaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
