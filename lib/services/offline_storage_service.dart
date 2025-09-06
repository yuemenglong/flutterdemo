import '../interfaces/storage_interface.dart';

class OfflineStorageService implements IStorageService {
  static int _counterValue = 0;
  
  @override
  Future<void> saveCounter(int value) async {
    await Future.delayed(const Duration(milliseconds: 10));
    _counterValue = value;
    print('Offline Storage: Saved counter value: $value to memory');
  }

  @override
  Future<int> getCounter() async {
    await Future.delayed(const Duration(milliseconds: 10));
    print('Offline Storage: Retrieved counter value: $_counterValue from memory');
    return _counterValue;
  }

  @override
  Future<void> clearCounter() async {
    await Future.delayed(const Duration(milliseconds: 5));
    _counterValue = 0;
    print('Offline Storage: Cleared counter value from memory');
  }
}