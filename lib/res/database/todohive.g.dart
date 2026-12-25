// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'todohive.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class TodohiveAdapter extends TypeAdapter<Todohive> {
  @override
  final typeId = 0;

  @override
  Todohive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        default:
          reader.read();
      }
    }
    return Todohive(headliner: field0 as String, textins: field1 as String);
  }

  @override
  void write(BinaryWriter writer, Todohive obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.headliner)
      ..writeByte(1)
      ..write(obj.textins);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TodohiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
