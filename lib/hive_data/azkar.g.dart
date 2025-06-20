// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'azkar.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AzkarAdapter extends TypeAdapter<Azkar> {
  @override
  final int typeId = 0;

  @override
  Azkar read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Azkar(
      arabic: fields[0] as String,
      english: fields[1] as String,
      urdu: fields[2] as String,
      repeats: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Azkar obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.arabic)
      ..writeByte(1)
      ..write(obj.english)
      ..writeByte(2)
      ..write(obj.urdu)
      ..writeByte(3)
      ..write(obj.repeats);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AzkarAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
