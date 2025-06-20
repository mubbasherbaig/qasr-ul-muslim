// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rabi_dua.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RabiDuaAdapter extends TypeAdapter<RabiDua> {
  @override
  final int typeId = 2;

  @override
  RabiDua read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RabiDua(
      id: fields[0] as int,
      surahNumber: fields[1] as String,
      arabic: fields[2] as String,
      urduTranslation: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, RabiDua obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.surahNumber)
      ..writeByte(2)
      ..write(obj.arabic)
      ..writeByte(3)
      ..write(obj.urduTranslation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RabiDuaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
