import '../interfaces/storage_interface.dart';

class HiveStorageService implements IStorageService {
  @override
  Future<void> saveCounter(int value) async {
    await Future.delayed(const Duration(milliseconds: 50));
    print('Hive: Saving counter value: $value');
  }

  @override
  Future<int> getCounter() async {
    await Future.delayed(const Duration(milliseconds: 50));
    print('Hive: Getting counter value');
    return 0;
  }

  @override
  Future<void> clearCounter() async {
    await Future.delayed(const Duration(milliseconds: 20));
    print('Hive: Clearing counter value');
  }
}