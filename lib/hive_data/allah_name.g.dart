// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allah_name.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AllahNameAdapter extends TypeAdapter<AllahName> {
  @override
  final int typeId = 1;

  @override
  AllahName read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AllahName(
      name: fields[0] as String,
      english: fields[1] as String,
      urdu: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AllahName obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.english)
      ..writeByte(2)
      ..write(obj.urdu);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AllahNameAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
