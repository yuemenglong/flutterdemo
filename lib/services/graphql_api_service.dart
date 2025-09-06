import '../interfaces/api_interface.dart';

class GraphQLApiService implements IApiService {
  @override
  Future<Map<String, dynamic>> getCounterData() async {
    await Future.delayed(const Duration(milliseconds: 400));
    print('GraphQL API: Getting counter data');
    return {'counter': 0, 'timestamp': DateTime.now().millisecondsSinceEpoch};
  }

  @override
  Future<void> updateCounterData(int value) async {
    await Future.delayed(const Duration(milliseconds: 250));
    print('GraphQL API: Updating counter data to: $value');
  }

  @override
  Future<bool> isConnected() async {
    await Future.delayed(const Duration(milliseconds: 80));
    return true;
  }
}