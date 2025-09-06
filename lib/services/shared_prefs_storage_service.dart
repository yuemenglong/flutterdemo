import '../interfaces/storage_interface.dart';

class SharedPrefsStorageService implements IStorageService {
  static const String _counterKey = 'counter_value';

  @override
  Future<void> saveCounter(int value) async {
    await Future.delayed(const Duration(milliseconds: 100));
    print('SharedPrefs: Saving counter value: $value');
  }

  @override
  Future<int> getCounter() async {
    await Future.delayed(const Duration(milliseconds: 100));
    print('SharedPrefs: Getting counter value');
    return 0;
  }

  @override
  Future<void> clearCounter() async {
    await Future.delayed(const Duration(milliseconds: 50));
    print('SharedPrefs: Clearing counter value');
  }
}