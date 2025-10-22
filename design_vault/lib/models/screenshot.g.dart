// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'screenshot.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ScreenshotAdapter extends TypeAdapter<Screenshot> {
  @override
  final int typeId = 0;

  @override
  Screenshot read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Screenshot(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      imagePath: fields[3] as String,
      thumbnailPath: fields[4] as String,
      tags: (fields[5] as List).cast<String>(),
      categories: (fields[6] as List).cast<String>(),
      projectId: fields[7] as String,
      designSpecId: fields[8] as String,
      createdAt: fields[9] as DateTime,
      updatedAt: fields[10] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Screenshot obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.imagePath)
      ..writeByte(4)
      ..write(obj.thumbnailPath)
      ..writeByte(5)
      ..write(obj.tags)
      ..writeByte(6)
      ..write(obj.categories)
      ..writeByte(7)
      ..write(obj.projectId)
      ..writeByte(8)
      ..write(obj.designSpecId)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScreenshotAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
