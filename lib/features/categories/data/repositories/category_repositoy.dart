import 'package:hive/hive.dart';
import 'package:library_app/core/error/app_exception.dart';

import '../../../../core/db/repository/base_repository.dart';
import '../models/category.dart';

class CategoryRepository extends BaseRepository<Category> {
  CategoryRepository() : super('categoriesBox');

  Future<void> ensureDefaultCategory() async {
    await init();

    final hasDefault = box.containsKey('default');
    final isEmpty = box.isEmpty;

    if (hasDefault || isEmpty) {
      final defaultCategory = Category(id: 'default', name: 'General');
      await save(defaultCategory.id, defaultCategory);
    }

    print(debugPrintCategories());
  }

  Future<void> debugPrintCategories() async {
    final box = await Hive.openBox<Category>('categoriesBox');

    print('📦 CategoriesBox length: ${box.length}');
    for (var key in box.keys) {
      final value = box.get(key);
      print('➡️ Key: $key | Value: ${value?.name} | PDFs: ${value?.pdfPaths}');
    }
  }

  Future<void> addCategory(String name) async {
    final category = Category(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
    );
    try {
      await save(category.id, category);
    } catch (e, st) {
      throw AppException("Failed to save category", stackTrace: st);
    }
  }

  Future<void> deleteCategory(String id) async {
    if (id == 'default') return;

    try {
      await delete(id);
    } catch (e, st) {
      throw AppException("Failed to delete category", stackTrace: st);
    }
  }

  Future<List<Category>> getAllCategories() async {
    if (box.isEmpty) {
      await ensureDefaultCategory();
    }

    try {
      return getAll();
    } catch (e, st) {
      throw AppException("Failed to save category", stackTrace: st);
    }
  }

  Future<void> updateCategory(Category updated) async {
    if (!box.containsKey(updated.id)) {
      throw AppException("Category not found.");
    }

    final duplicate = box.values.any(
      (c) =>
          c.name.toLowerCase() == updated.name.toLowerCase() &&
          c.id != updated.id,
    );

    print(duplicate);
    if (duplicate) {
      throw AppException("A category with that name already exists.");
    }

    await box.put(updated.id, updated);
  }
}
