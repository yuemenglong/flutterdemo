import '../interfaces/storage_interface.dart';

class MockStorageService implements IStorageService {
  @override
  Future<void> saveCounter(int value) async {
    print('Mock Storage: Pretending to save counter value: $value');
  }

  @override
  Future<int> getCounter() async {
    print('Mock Storage: Pretending to get counter value');
    return 0;
  }

  @override
  Future<void> clearCounter() async {
    print('Mock Storage: Pretending to clear counter value');
  }
}