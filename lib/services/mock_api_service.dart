import '../interfaces/api_interface.dart';

class MockApiService implements IApiService {
  @override
  Future<Map<String, dynamic>> getCounterData() async {
    print('Mock API: Pretending to get counter data');
    return {'counter': 0, 'timestamp': DateTime.now().millisecondsSinceEpoch};
  }

  @override
  Future<void> updateCounterData(int value) async {
    print('Mock API: Pretending to update counter data to: $value');
  }

  @override
  Future<bool> isConnected() async {
    print('Mock API: Pretending to check connection');
    return true;
  }
}