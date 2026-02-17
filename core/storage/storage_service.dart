import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'i_storage_service.dart';
import 'storage_keys.dart';

/// Basit key-value storage.
///
/// - Secure olması gereken key'ler [`StorageKeys.isSecure`] ile işaretlenir
///   ve `FlutterSecureStorage` üzerinde tutulur.
/// - Diğer tüm key'ler `SharedPreferences` üzerinde tutulur.
final class StorageService implements IStorageService {
  StorageService._();
  static StorageService instance = StorageService._();

  SharedPreferences? _prefs;
  final FlutterSecureStorage _secure = const FlutterSecureStorage();

  Future<SharedPreferences> get _storage async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  Future<void> _writeShared(String key, String value) async {
    final prefs = await _storage;
    await prefs.setString(key, value);
  }

  Future<String?> _readShared(String key) async {
    final prefs = await _storage;
    return prefs.getString(key);
  }

  Future<void> _deleteShared(String key) async {
    final prefs = await _storage;
    await prefs.remove(key);
  }

  Future<bool> _containsShared(String key) async {
    final prefs = await _storage;
    return prefs.containsKey(key);
  }

  @override
  Future<void> write(StorageKeys key, String value) async {
    if (key.isSecure) {
      await _secure.write(key: key.key, value: value);
    } else {
      await _writeShared(key.key, value);
    }
  }

  @override
  Future<String?> read(StorageKeys key) async {
    if (key.isSecure) {
      return _secure.read(key: key.key);
    } else {
      return _readShared(key.key);
    }
  }

  @override
  Future<void> delete(StorageKeys key) async {
    if (key.isSecure) {
      await _secure.delete(key: key.key);
    } else {
      await _deleteShared(key.key);
    }
  }

  @override
  Future<bool> containsKey(StorageKeys key) async {
    if (key.isSecure) {
      return _secure.containsKey(key: key.key);
    } else {
      return _containsShared(key.key);
    }
  }

  @override
  Future<void> clearAll() async {
    final prefs = await _storage;
    await prefs.clear();
    await _secure.deleteAll();
  }
}
