abstract class IStorageService {
  Future<void> saveCounter(int value);
  Future<int> getCounter();
  Future<void> clearCounter();
}