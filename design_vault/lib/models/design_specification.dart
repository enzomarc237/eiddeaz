import 'package:hive/hive.dart';

part 'design_specification.g.dart';

@HiveType(typeId: 2)
class DesignSpecification extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String screenshotId;

  @HiveField(2)
  final DateTime createdAt;

  @HiveField(3)
  final DateTime updatedAt;

  @HiveField(4)
  final Typography typography;

  @HiveField(5)
  final Colors colors;

  @HiveField(6)
  final Layout layout;

  @HiveField(7)
  final List<Component> components;

  DesignSpecification({
    required this.id,
    required this.screenshotId,
    required this.createdAt,
    required this.updatedAt,
    required this.typography,
    required this.colors,
    required this.layout,
    required this.components,
  });

  factory DesignSpecification.fromJson(Map<String, dynamic> json) {
    return DesignSpecification(
      id: json['id'],
      screenshotId: json['screenshotId'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      typography: Typography.fromJson(json['typography']),
      colors: Colors.fromJson(json['colors']),
      layout: Layout.fromJson(json['layout']),
      components: (json['components'] as List)
          .map((component) => Component.fromJson(component))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'screenshotId': screenshotId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'typography': typography.toJson(),
      'colors': colors.toJson(),
      'layout': layout.toJson(),
      'components': components.map((component) => component.toJson()).toList(),
    };
  }
}

@HiveType(typeId: 3)
class Typography {
  @HiveField(0)
  final List<FontFamily> fontFamilies;

  @HiveField(1)
  final List<FontSize> fontSizes;

  @HiveField(2)
  final Map<String, dynamic> styles;

  Typography({
    required this.fontFamilies,
    required this.fontSizes,
    required this.styles,
  });

  factory Typography.fromJson(Map<String, dynamic> json) {
    return Typography(
      fontFamilies: (json['fontFamilies'] as List)
          .map((fontFamily) => FontFamily.fromJson(fontFamily))
          .toList(),
      fontSizes: (json['fontSizes'] as List)
          .map((fontSize) => FontSize.fromJson(fontSize))
          .toList(),
      styles: json['styles'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fontFamilies': fontFamilies.map((fontFamily) => fontFamily.toJson()).toList(),
      'fontSizes': fontSizes.map((fontSize) => fontSize.toJson()).toList(),
      'styles': styles,
    };
  }
}

@HiveType(typeId: 4)
class FontFamily {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String slug;

  @HiveField(2)
  final String fontFamily;

  @HiveField(3)
  final List<FontFace> fontFace;

  FontFamily({
    required this.name,
    required this.slug,
    required this.fontFamily,
    required this.fontFace,
  });

  factory FontFamily.fromJson(Map<String, dynamic> json) {
    return FontFamily(
      name: json['name'],
      slug: json['slug'],
      fontFamily: json['fontFamily'],
      fontFace: (json['fontFace'] as List)
          .map((fontFace) => FontFace.fromJson(fontFace))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'slug': slug,
      'fontFamily': fontFamily,
      'fontFace': fontFace.map((fontFace) => fontFace.toJson()).toList(),
    };
  }
}

@HiveType(typeId: 5)
class FontFace {
  @HiveField(0)
  final String fontFamily;

  @HiveField(1)
  final String fontWeight;

  @HiveField(2)
  final String fontStyle;

  @HiveField(3)
  final List<String> src;

  FontFace({
    required this.fontFamily,
    required this.fontWeight,
    required this.fontStyle,
    required this.src,
  });

  factory FontFace.fromJson(Map<String, dynamic> json) {
    return FontFace(
      fontFamily: json['fontFamily'],
      fontWeight: json['fontWeight'],
      fontStyle: json['fontStyle'],
      src: List<String>.from(json['src']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fontFamily': fontFamily,
      'fontWeight': fontWeight,
      'fontStyle': fontStyle,
      'src': src,
    };
  }
}

@HiveType(typeId: 6)
class FontSize {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String slug;

  @HiveField(2)
  final String size;

  @HiveField(3)
  final Map<String, dynamic> fluid;

  FontSize({
    required this.name,
    required this.slug,
    required this.size,
    required this.fluid,
  });

  factory FontSize.fromJson(Map<String, dynamic> json) {
    return FontSize(
      name: json['name'],
      slug: json['slug'],
      size: json['size'],
      fluid: json['fluid'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'slug': slug,
      'size': size,
      'fluid': fluid,
    };
  }
}

@HiveType(typeId: 7)
class Colors {
  @HiveField(0)
  final List<ColorPalette> palette;

  Colors({
    required this.palette,
  });

  factory Colors.fromJson(Map<String, dynamic> json) {
    return Colors(
      palette: (json['palette'] as List)
          .map((color) => ColorPalette.fromJson(color))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'palette': palette.map((color) => color.toJson()).toList(),
    };
  }
}

@HiveType(typeId: 8)
class ColorPalette {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String slug;

  @HiveField(2)
  final String color;

  ColorPalette({
    required this.name,
    required this.slug,
    required this.color,
  });

  factory ColorPalette.fromJson(Map<String, dynamic> json) {
    return ColorPalette(
      name: json['name'],
      slug: json['slug'],
      color: json['color'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'slug': slug,
      'color': color,
    };
  }
}

@HiveType(typeId: 9)
class Layout {
  @HiveField(0)
  final String type;

  @HiveField(1)
  final int columns;

  @HiveField(2)
  final String gutterWidth;

  @HiveField(3)
  final String maxWidth;

  Layout({
    required this.type,
    required this.columns,
    required this.gutterWidth,
    required this.maxWidth,
  });

  factory Layout.fromJson(Map<String, dynamic> json) {
    return Layout(
      type: json['type'],
      columns: json['columns'],
      gutterWidth: json['gutterWidth'],
      maxWidth: json['maxWidth'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'columns': columns,
      'gutterWidth': gutterWidth,
      'maxWidth': maxWidth,
    };
  }
}

@HiveType(typeId: 10)
class Component {
  @HiveField(0)
  final String type;

  @HiveField(1)
  final String label;

  @HiveField(2)
  final Map<String, dynamic> styles;

  Component({
    required this.type,
    required this.label,
    required this.styles,
  });

  factory Component.fromJson(Map<String, dynamic> json) {
    return Component(
      type: json['type'],
      label: json['label'],
      styles: json['styles'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'label': label,
      'styles': styles,
    };
  }
}
