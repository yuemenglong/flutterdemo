import 'package:get/get.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';

class CounterController extends GetxController implements ICounterController {
  final RxInt _counter = 0.obs;
  final RxBool _isLoading = false.obs;
  
  late final IStorageService _storageService;
  late final IApiService _apiService;
  
  int get counter => _counter.value;
  bool get isLoading => _isLoading.value;
  
  @override
  void onInit() {
    super.onInit();
    _storageService = Get.find<IStorageService>();
    _apiService = Get.find<IApiService>();
    _loadCounter();
  }
  
  Future<void> _loadCounter() async {
    _isLoading.value = true;
    try {
      final savedValue = await _storageService.getCounter();
      _counter.value = savedValue;
    } catch (e) {
      print('Error loading counter: $e');
    } finally {
      _isLoading.value = false;
    }
  }
  
  Future<void> increment() async {
    _counter.value++;
    await _saveCounter();
    await _syncWithApi();
  }
  
  Future<void> decrement() async {
    if (_counter.value > 0) {
      _counter.value--;
      await _saveCounter();
      await _syncWithApi();
    }
  }
  
  Future<void> reset() async {
    _counter.value = 0;
    await _storageService.clearCounter();
    await _syncWithApi();
  }
  
  Future<void> _saveCounter() async {
    try {
      await _storageService.saveCounter(_counter.value);
    } catch (e) {
      print('Error saving counter: $e');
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