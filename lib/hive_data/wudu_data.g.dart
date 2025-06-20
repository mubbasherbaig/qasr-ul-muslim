// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wudu_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WuduDataAdapter extends TypeAdapter<WuduData> {
  @override
  final int typeId = 8;

  @override
  WuduData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WuduData(
      titleEnglish: fields[0] as String,
      titleUrdu: fields[1] as String,
      textEnglish: fields[2] as String,
      textUrdu: fields[3] as String,
      steps: (fields[4] as List).cast<WuduStep>(),
      reference: fields[5] as String,
      duaBefore: fields[6] as WuduDua?,
      duaAfter: fields[7] as WuduDua?,
    );
  }

  @override
  void write(BinaryWriter writer, WuduData obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.titleEnglish)
      ..writeByte(1)
      ..write(obj.titleUrdu)
      ..writeByte(2)
      ..write(obj.textEnglish)
      ..writeByte(3)
      ..write(obj.textUrdu)
      ..writeByte(4)
      ..write(obj.steps)
      ..writeByte(5)
      ..write(obj.reference)
      ..writeByte(6)
      ..write(obj.duaBefore)
      ..writeByte(7)
      ..write(obj.duaAfter);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WuduDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WuduStepAdapter extends TypeAdapter<WuduStep> {
  @override
  final int typeId = 9;

  @override
  WuduStep read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WuduStep(
      urdu: fields[0] as String,
      english: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, WuduStep obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.urdu)
      ..writeByte(1)
      ..write(obj.english);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WuduStepAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WuduDuaAdapter extends TypeAdapter<WuduDua> {
  @override
  final int typeId = 10;

  @override
  WuduDua read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return WuduDua(
      arabic: fields[0] as String,
      urdu: fields[1] as String,
      english: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, WuduDua obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.arabic)
      ..writeByte(1)
      ..write(obj.urdu)
      ..writeByte(2)
      ..write(obj.english);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WuduDuaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
