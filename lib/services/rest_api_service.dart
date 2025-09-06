import '../interfaces/api_interface.dart';

class RestApiService implements IApiService {
  @override
  Future<Map<String, dynamic>> getCounterData() async {
    await Future.delayed(const Duration(milliseconds: 500));
    print('REST API: Getting counter data');
    return {'counter': 0, 'timestamp': DateTime.now().millisecondsSinceEpoch};
  }

  @override
  Future<void> updateCounterData(int value) async {
    await Future.delayed(const Duration(milliseconds: 300));
    print('REST API: Updating counter data to: $value');
  }

  @override
  Future<bool> isConnected() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return true;
  }
}