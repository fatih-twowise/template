import 'package:shared_preferences/shared_preferences.dart';

/// Basit key-value storage (SharedPreferences tabanlı).
final class StorageService {
  StorageService._();
  static StorageService instance = StorageService._();

  SharedPreferences? _prefs;

  Future<SharedPreferences> get _storage async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  Future<void> write(String key, String value) async {
    final prefs = await _storage;
    await prefs.setString(key, value);
  }

  Future<String?> read(String key) async {
    final prefs = await _storage;
    return prefs.getString(key);
  }

  Future<void> remove(String key) async {
    final prefs = await _storage;
    await prefs.remove(key);
  }
}
