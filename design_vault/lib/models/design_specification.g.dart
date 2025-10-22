// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'design_specification.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DesignSpecificationAdapter extends TypeAdapter<DesignSpecification> {
  @override
  final int typeId = 2;

  @override
  DesignSpecification read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DesignSpecification(
      id: fields[0] as String,
      screenshotId: fields[1] as String,
      createdAt: fields[2] as DateTime,
      updatedAt: fields[3] as DateTime,
      typography: fields[4] as Typography,
      colors: fields[5] as Colors,
      layout: fields[6] as Layout,
      components: (fields[7] as List).cast<Component>(),
    );
  }

  @override
  void write(BinaryWriter writer, DesignSpecification obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.screenshotId)
      ..writeByte(2)
      ..write(obj.createdAt)
      ..writeByte(3)
      ..write(obj.updatedAt)
      ..writeByte(4)
      ..write(obj.typography)
      ..writeByte(5)
      ..write(obj.colors)
      ..writeByte(6)
      ..write(obj.layout)
      ..writeByte(7)
      ..write(obj.components);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DesignSpecificationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TypographyAdapter extends TypeAdapter<Typography> {
  @override
  final int typeId = 3;

  @override
  Typography read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Typography(
      fontFamilies: (fields[0] as List).cast<FontFamily>(),
      fontSizes: (fields[1] as List).cast<FontSize>(),
      styles: (fields[2] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, Typography obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.fontFamilies)
      ..writeByte(1)
      ..write(obj.fontSizes)
      ..writeByte(2)
      ..write(obj.styles);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypographyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FontFamilyAdapter extends TypeAdapter<FontFamily> {
  @override
  final int typeId = 4;

  @override
  FontFamily read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FontFamily(
      name: fields[0] as String,
      slug: fields[1] as String,
      fontFamily: fields[2] as String,
      fontFace: (fields[3] as List).cast<FontFace>(),
    );
  }

  @override
  void write(BinaryWriter writer, FontFamily obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.slug)
      ..writeByte(2)
      ..write(obj.fontFamily)
      ..writeByte(3)
      ..write(obj.fontFace);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FontFamilyAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FontFaceAdapter extends TypeAdapter<FontFace> {
  @override
  final int typeId = 5;

  @override
  FontFace read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FontFace(
      fontFamily: fields[0] as String,
      fontWeight: fields[1] as String,
      fontStyle: fields[2] as String,
      src: (fields[3] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, FontFace obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.fontFamily)
      ..writeByte(1)
      ..write(obj.fontWeight)
      ..writeByte(2)
      ..write(obj.fontStyle)
      ..writeByte(3)
      ..write(obj.src);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FontFaceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FontSizeAdapter extends TypeAdapter<FontSize> {
  @override
  final int typeId = 6;

  @override
  FontSize read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FontSize(
      name: fields[0] as String,
      slug: fields[1] as String,
      size: fields[2] as String,
      fluid: (fields[3] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, FontSize obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.slug)
      ..writeByte(2)
      ..write(obj.size)
      ..writeByte(3)
      ..write(obj.fluid);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FontSizeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ColorsAdapter extends TypeAdapter<Colors> {
  @override
  final int typeId = 7;

  @override
  Colors read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Colors(
      palette: (fields[0] as List).cast<ColorPalette>(),
    );
  }

  @override
  void write(BinaryWriter writer, Colors obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.palette);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ColorsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ColorPaletteAdapter extends TypeAdapter<ColorPalette> {
  @override
  final int typeId = 8;

  @override
  ColorPalette read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ColorPalette(
      name: fields[0] as String,
      slug: fields[1] as String,
      color: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ColorPalette obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.slug)
      ..writeByte(2)
      ..write(obj.color);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ColorPaletteAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class LayoutAdapter extends TypeAdapter<Layout> {
  @override
  final int typeId = 9;

  @override
  Layout read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Layout(
      type: fields[0] as String,
      columns: fields[1] as int,
      gutterWidth: fields[2] as String,
      maxWidth: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Layout obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.type)
      ..writeByte(1)
      ..write(obj.columns)
      ..writeByte(2)
      ..write(obj.gutterWidth)
      ..writeByte(3)
      ..write(obj.maxWidth);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LayoutAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ComponentAdapter extends TypeAdapter<Component> {
  @override
  final int typeId = 10;

  @override
  Component read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Component(
      type: fields[0] as String,
      label: fields[1] as String,
      styles: (fields[2] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, Component obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.type)
      ..writeByte(1)
      ..write(obj.label)
      ..writeByte(2)
      ..write(obj.styles);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ComponentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
