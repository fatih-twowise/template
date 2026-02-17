import 'storage_keys.dart';

abstract class IStorageService {
  Future<void> write(StorageKeys key, String value);
  Future<String?> read(StorageKeys key);
  Future<void> delete(StorageKeys key);
  Future<bool> containsKey(StorageKeys key);
  Future<void> clearAll();
}
