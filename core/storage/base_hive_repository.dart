import 'package:hive_flutter/hive_flutter.dart';

abstract class BaseHiveRepository<T> {
  final HiveInterface _hive;

  BaseHiveRepository(this._hive);

  String get boxName;

  Box<T>? _box;

  Future<Box<T>> get box async {
    if (_box?.isOpen ?? false) {
      return _box!;
    }

    try {
      _box = await _hive.openBox<T>(boxName);
    } catch (e) {
      if (e.toString().contains('register an adapter') ||
          e.toString().contains('TypeAdapter')) {
        rethrow;
      }

      try {
        if (await _hive.boxExists(boxName)) {
          await _hive.deleteBoxFromDisk(boxName);
        }
      } catch (_) {}

      _box = await _hive.openBox<T>(boxName);
    }

    return _box!;
  }

  Future<void> init() async {
    await box;
  }

  Future<void> put(String key, T item) async {
    final b = await box;
    await b.put(key, item);
  }

  Future<T?> get(String key) async {
    final b = await box;
    return b.get(key);
  }

  Future<List<T>> getAll() async {
    final b = await box;
    return b.values.toList();
  }

  Future<void> delete(String key) async {
    final b = await box;
    await b.delete(key);
  }

  Future<void> clear() async {
    final b = await box;
    await b.clear();
  }

  bool containsKey(String key) {
    if (_box != null && _box!.isOpen) {
      return _box!.containsKey(key);
    }

    return false;
  }
}
