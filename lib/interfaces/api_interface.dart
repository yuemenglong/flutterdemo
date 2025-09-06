abstract class IApiService {
  Future<Map<String, dynamic>> getCounterData();
  Future<void> updateCounterData(int value);
  Future<bool> isConnected();
}