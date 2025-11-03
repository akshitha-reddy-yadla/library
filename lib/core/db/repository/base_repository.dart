import 'package:hive/hive.dart';

import '../hive_db.dart';

abstract class BaseRepository<T> {
  final String boxName;
  late Box<T> box;
  final _db = HiveDB();

  BaseRepository(this.boxName);

  Future<void> init() async {
    box = await _db.openBox<T>(boxName);
  }

  Future<void> save(String key, T value) async {
    await _db.save(box, key, value);
  }

  Future<void> delete(String key) async {
    await _db.delete(box, key);
  }

  List<T> getAll() => _db.getAll(box);

  T? get(String key) => _db.get(box, key);

  Future<void> clear() async {
    await _db.clear(box);
  }
}
