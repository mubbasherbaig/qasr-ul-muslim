// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quranic_word.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuranicWordAdapter extends TypeAdapter<QuranicWord> {
  @override
  final int typeId = 11;

  @override
  QuranicWord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuranicWord(
      urduheading: fields[0] as String,
      engheading: fields[1] as String,
      subheading: fields[2] as String,
      n: fields[3] as String,
      name: fields[4] as String,
      urdu: fields[5] as String,
      eng: fields[6] as String,
      g: fields[7] as String,
      listName: fields[8] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, QuranicWord obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.urduheading)
      ..writeByte(1)
      ..write(obj.engheading)
      ..writeByte(2)
      ..write(obj.subheading)
      ..writeByte(3)
      ..write(obj.n)
      ..writeByte(4)
      ..write(obj.name)
      ..writeByte(5)
      ..write(obj.urdu)
      ..writeByte(6)
      ..write(obj.eng)
      ..writeByte(7)
      ..write(obj.g)
      ..writeByte(8)
      ..write(obj.listName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuranicWordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
