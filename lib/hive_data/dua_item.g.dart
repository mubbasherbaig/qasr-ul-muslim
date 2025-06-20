// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dua_item.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DuaItemAdapter extends TypeAdapter<DuaItem> {
  @override
  final int typeId = 5;

  @override
  DuaItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DuaItem(
      arabic: fields[0] as String,
      urdu: fields[1] as String,
      category: fields[2] as String,
      englishTranslation: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DuaItem obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.arabic)
      ..writeByte(1)
      ..write(obj.urdu)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.englishTranslation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DuaItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
