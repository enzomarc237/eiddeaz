import 'package:hive/hive.dart';

part 'screenshot.g.dart';

@HiveType(typeId: 0)
class Screenshot extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String imagePath;

  @HiveField(4)
  final String thumbnailPath;

  @HiveField(5)
  final List<String> tags;

  @HiveField(6)
  final List<String> categories;

  @HiveField(7)
  final String projectId;

  @HiveField(7)
  final String designSpecId;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final DateTime updatedAt;

  Screenshot({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.thumbnailPath,
    required this.tags,
    required this.projectId,
    required this.designSpecId,
    required this.createdAt,
    required this.updatedAt,
  });

  Screenshot copyWith({
    String? id,
    String? title,
    String? description,
    String? imagePath,
    String? thumbnailPath,
    List<String>? tags,
    List<String>? categories,
    String? projectId,
    String? designSpecId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Screenshot(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      thumbnailPath: thumbnailPath ?? this.thumbnailPath,
      tags: tags ?? this.tags,
      categories: categories ?? this.categories,
      projectId: projectId ?? this.projectId,
      designSpecId: designSpecId ?? this.designSpecId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'thumbnailPath': thumbnailPath,
      'tags': tags,
      'categories': categories,
      'projectId': projectId,
      'designSpecId': designSpecId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Screenshot.fromJson(Map<String, dynamic> json) {
    return Screenshot(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      imagePath: json['imagePath'],
      thumbnailPath: json['thumbnailPath'],
      tags: List<String>.from(json['tags']),
      categories: List<String>.from(json['categories']),
      projectId: json['projectId'],
      designSpecId: json['designSpecId'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
