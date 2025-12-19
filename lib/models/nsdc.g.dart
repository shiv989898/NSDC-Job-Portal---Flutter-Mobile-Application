// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nsdc.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NSDCAdapter extends TypeAdapter<NSDC> {
  @override
  final int typeId = 0;

  @override
  NSDC read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NSDC(
      nsdcId: fields[0] as String,
      name: fields[1] as String,
      location: fields[2] as String,
      createdAt: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, NSDC obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.nsdcId)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.location)
      ..writeByte(3)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NSDCAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
