import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_app/core/error/app_exception.dart';

import '../data/models/category.dart';
import '../data/repositories/category_repositoy.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  final repo = CategoryRepository();
  repo.ensureDefaultCategory();
  return repo;
});

final categoriesProvider =
    StateNotifierProvider<CategoryNotifier, List<Category>>(
  (ref) => CategoryNotifier(ref.read(categoryRepositoryProvider)),
);

class CategoryNotifier extends StateNotifier<List<Category>> {
  final CategoryRepository _repo;

  CategoryNotifier(this._repo) : super([]) {
    load();
  }

  Future<void> load() async {
    await _repo.ensureDefaultCategory();
    state = await _repo.getAllCategories();
  }

  Future<void> add(String name) async {
    await _repo.addCategory(name);
    state = await _repo.getAllCategories();
  }

  Future<void> remove(String id) async {
    await _repo.deleteCategory(id);
    state = await _repo.getAllCategories();
  }

  Future<void> update(String id, String name) async {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      throw AppException("Category name cannot be empty.");
    }

    print(trimmedName);

    // 1️⃣ Check if the category exists
    final existingIndex = state.indexWhere((c) => c.id == id);
    if (existingIndex == -1) {
      throw AppException("Category not found.");
    }

    // 2️⃣ Check for duplicate name (case-insensitive, exclude same ID)
    final duplicate = state.any(
        (c) => c.name.toLowerCase() == trimmedName.toLowerCase());
    if (duplicate) {
      throw AppException("A category with that name already exists.");
    }

    // 3️⃣ Proceed to update
    final existing = state[existingIndex];
    final updated = existing.copyWith(name: trimmedName);

    await _repo.updateCategory(updated);

    // Update state immutably
    // state = [
    //   for (final c in state)
    //     if (c.id == id) updated else c,
    // ];

    state = await _repo.getAllCategories();
  }
}
