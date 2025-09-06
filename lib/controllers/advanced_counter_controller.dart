import 'package:get/get.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';

class AdvancedCounterController extends GetxController implements ICounterController {
  final RxInt _counter = 0.obs;
  final RxBool _isLoading = false.obs;
  final RxString _status = ''.obs;
  
  late final IStorageService _storageService;
  late final IApiService _apiService;
  
  @override
  int get counter => _counter.value;
  
  @override
  bool get isLoading => _isLoading.value;
  
  String get status => _status.value;
  
  @override
  void onInit() {
    super.onInit();
    _storageService = Get.find<IStorageService>();
    _apiService = Get.find<IApiService>();
    _loadCounter();
  }
  
  Future<void> _loadCounter() async {
    _isLoading.value = true;
    _status.value = 'Loading...';
    try {
      final savedValue = await _storageService.getCounter();
      _counter.value = savedValue;
      _status.value = 'Loaded from storage';
      
      if (await _apiService.isConnected()) {
        final apiData = await _apiService.getCounterData();
        _counter.value = apiData['counter'] ?? 0;
        _status.value = 'Synced with API';
      }
    } catch (e) {
      _status.value = 'Error loading: $e';
    } finally {
      _isLoading.value = false;
    }
  }
  
  @override
  Future<void> increment() async {
    _counter.value++;
    _status.value = 'Incrementing...';
    await _saveAndSync();
  }
  
  @override
  Future<void> decrement() async {
    if (_counter.value > 0) {
      _counter.value--;
      _status.value = 'Decrementing...';
      await _saveAndSync();
    }
  }
  
  @override
  Future<void> reset() async {
    _counter.value = 0;
    _status.value = 'Resetting...';
    await _storageService.clearCounter();
    await _syncWithApi();
    _status.value = 'Reset complete';
  }
  
  Future<void> _saveAndSync() async {
    try {
      await _storageService.saveCounter(_counter.value);
      await _syncWithApi();
      _status.value = 'Saved and synced';
    } catch (e) {
      _status.value = 'Error: $e';
    }
  }
  
  Future<void> _syncWithApi() async {
    try {
      if (await _apiService.isConnected()) {
        await _apiService.updateCounterData(_counter.value);
      }
    } catch (e) {
      print('Error syncing with API: $e');
    }
  }
}