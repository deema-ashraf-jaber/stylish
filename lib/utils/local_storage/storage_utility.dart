import 'package:get_storage/get_storage.dart';

class TLocalStorage {
  static final TLocalStorage _instance = TLocalStorage._internal();

  factory TLocalStorage() {
    return _instance;
  }

  TLocalStorage._internal();

  final _storge = GetStorage();

  Future<void> saveDate<T>(String key, T value) async {
    await _storge.write(key, value);
  }

  T? readDate<T>(String key) {
    return _storge.read<T>(key);
  }

  Future<void> removeDate(String key) async {
    await _storge.remove(key);
  }

  Future<void> clearAll() async {
    await _storge.erase();
  }
}
