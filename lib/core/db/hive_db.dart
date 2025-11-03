import 'package:hive_flutter/hive_flutter.dart';

class HiveDB {
  HiveDB._internal();
  static final HiveDB _instance = HiveDB._internal();
  factory HiveDB() => _instance;

  Future<void> init(List<TypeAdapter> adapters) async {
    await Hive.initFlutter();
    for (var adapter in adapters) {
      if (!Hive.isAdapterRegistered(adapter.typeId)) {
        Hive.registerAdapter(adapter);
      }
    }
  }

  Future<Box<T>> openBox<T>(String name) async {
    return await Hive.openBox<T>(name);
  }

  Future<void> save<T>(Box<T> box, String key, T value) async {
    await box.put(key, value);
  }

  Future<void> delete<T>(Box<T> box, String key) async {
    await box.delete(key);
  }

  List<T> getAll<T>(Box<T> box) => box.values.toList();

  T? get<T>(Box<T> box, String key) => box.get(key);

  Future<void> clear<T>(Box<T> box) async => await box.clear();
}
