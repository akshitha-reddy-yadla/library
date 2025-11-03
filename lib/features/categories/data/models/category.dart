import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 0)
class Category extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final List<String> pdfPaths;

  Category({
    required this.id,
    required this.name,
    this.pdfPaths = const [],
  });

  Category copyWith({
    String? id,
    String? name,
    List<String>? pdfPaths,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      pdfPaths: pdfPaths ?? this.pdfPaths,
    );
  }
}
