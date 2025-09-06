import '../interfaces/api_interface.dart';

class OfflineApiService implements IApiService {
  static int _lastSyncedValue = 0;
  static final List<Map<String, dynamic>> _syncQueue = [];
  
  @override
  Future<Map<String, dynamic>> getCounterData() async {
    await Future.delayed(const Duration(milliseconds: 50));
    print('Offline API: Retrieved last synced value: $_lastSyncedValue');
    return {
      'counter': _lastSyncedValue,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'offline': true,
    };
  }

  @override
  Future<void> updateCounterData(int value) async {
    await Future.delayed(const Duration(milliseconds: 30));
    _lastSyncedValue = value;
    _syncQueue.add({
      'value': value,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
    print('Offline API: Queued for sync when online - value: $value');
  }

  @override
  Future<bool> isConnected() async {
    await Future.delayed(const Duration(milliseconds: 10));
    return false;
  }
  
  List<Map<String, dynamic>> get pendingSync => List.unmodifiable(_syncQueue);
  
  Future<void> clearSyncQueue() async {
    _syncQueue.clear();
    print('Offline API: Sync queue cleared');
  }
}