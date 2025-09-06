import 'package:get/get.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';

class ErrorDemoController extends GetxController implements ICounterController {
  final RxInt _counter = 0.obs;
  final RxBool _isLoading = false.obs;
  final RxString _errorMessage = ''.obs;
  
  IStorageService? _storageService;
  IApiService? _apiService;
  
  @override
  int get counter => _counter.value;
  
  @override
  bool get isLoading => _isLoading.value;
  
  String get errorMessage => _errorMessage.value;
  
  @override
  void onInit() {
    super.onInit();
    _tryToInitializeServices();
  }
  
  void _tryToInitializeServices() {
    try {
      _storageService = Get.find<IStorageService>();
      print('ErrorDemo: Successfully found IStorageService');
    } catch (e) {
      _errorMessage.value = 'IStorageService not found: $e';
      print('ErrorDemo: Failed to find IStorageService - $e');
    }
    
    try {
      _apiService = Get.find<IApiService>();
      print('ErrorDemo: Successfully found IApiService');
    } catch (e) {
      _errorMessage.value = 'IApiService not found: $e';
      print('ErrorDemo: Failed to find IApiService - $e');
    }
  }
  
  @override
  Future<void> increment() async {
    if (_storageService != null) {
      _counter.value++;
      await _saveCounter();
    } else {
      _errorMessage.value = 'Cannot increment: Storage service not available';
      print('ErrorDemo: Cannot increment - no storage service');
    }
  }
  
  @override
  Future<void> decrement() async {
    if (_storageService != null && _counter.value > 0) {
      _counter.value--;
      await _saveCounter();
    } else if (_storageService == null) {
      _errorMessage.value = 'Cannot decrement: Storage service not available';
      print('ErrorDemo: Cannot decrement - no storage service');
    }
  }
  
  @override
  Future<void> reset() async {
    if (_storageService != null) {
      _counter.value = 0;
      await _storageService!.clearCounter();
    } else {
      _counter.value = 0;
      _errorMessage.value = 'Reset locally only: Storage service not available';
      print('ErrorDemo: Reset locally only - no storage service');
    }
  }
  
  Future<void> _saveCounter() async {
    try {
      await _storageService?.saveCounter(_counter.value);
      _errorMessage.value = '';
    } catch (e) {
      _errorMessage.value = 'Save failed: $e';
      print('ErrorDemo: Save failed - $e');
    }
  }
  
  void demonstrateGetFindBehaviors() {
    print('\n=== GetX Dependency Retrieval Behaviors ===');
    
    // 1. Get.find() - 会抛出异常
    print('1. Testing Get.find() for missing dependency:');
    try {
      final missingService = Get.find<String>(tag: 'nonexistent');
      print('   Found: $missingService');
    } catch (e) {
      print('   Exception thrown: $e');
    }
    
    // 2. 安全获取依赖的方法
    print('\n2. Testing safe dependency retrieval:');
    try {
      if (Get.isRegistered<String>(tag: 'nonexistent')) {
        final service = Get.find<String>(tag: 'nonexistent');
        print('   Found: $service');
      } else {
        print('   Result: Service not registered, safely handled');
      }
    } catch (e) {
      print('   Exception: $e');
    }
    
    // 3. Get.isRegistered() - 检查是否已注册
    print('\n3. Testing Get.isRegistered():');
    print('   IStorageService registered: ${Get.isRegistered<IStorageService>()}');
    print('   IApiService registered: ${Get.isRegistered<IApiService>()}');
    print('   String with tag "nonexistent" registered: ${Get.isRegistered<String>(tag: 'nonexistent')}');
    
    print('\n=== End Demo ===\n');
  }
}