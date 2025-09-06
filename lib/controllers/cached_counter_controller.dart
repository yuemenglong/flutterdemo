import 'dart:async';
import 'package:get/get.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';

class CachedCounterController extends GetxController implements ICounterController {
  final RxInt _counter = 0.obs;
  final RxBool _isLoading = false.obs;
  final RxInt _cacheHits = 0.obs;
  
  late final IStorageService _storageService;
  late final IApiService _apiService;
  Timer? _syncTimer;
  
  final Map<String, dynamic> _cache = {};
  
  @override
  int get counter => _counter.value;
  
  @override
  bool get isLoading => _isLoading.value;
  
  int get cacheHits => _cacheHits.value;
  
  @override
  void onInit() {
    super.onInit();
    _storageService = Get.find<IStorageService>();
    _apiService = Get.find<IApiService>();
    _loadCounter();
    _startAutoSync();
  }
  
  void _startAutoSync() {
    _syncTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      _backgroundSync();
    });
  }
  
  Future<void> _loadCounter() async {
    _isLoading.value = true;
    try {
      if (_cache.containsKey('counter')) {
        _counter.value = _cache['counter'];
        _cacheHits.value++;
        print('Cache: Loaded from cache');
      } else {
        final savedValue = await _storageService.getCounter();
        _counter.value = savedValue;
        _cache['counter'] = savedValue;
        print('Cache: Loaded from storage');
      }
    } catch (e) {
      print('Cache: Error loading counter: $e');
    } finally {
      _isLoading.value = false;
    }
  }
  
  @override
  Future<void> increment() async {
    _counter.value++;
    _cache['counter'] = _counter.value;
    _deferredSave();
  }
  
  @override
  Future<void> decrement() async {
    if (_counter.value > 0) {
      _counter.value--;
      _cache['counter'] = _counter.value;
      _deferredSave();
    }
  }
  
  @override
  Future<void> reset() async {
    _counter.value = 0;
    _cache['counter'] = 0;
    await _storageService.clearCounter();
    await _syncWithApi();
  }
  
  void _deferredSave() {
    Future.delayed(const Duration(milliseconds: 500), () async {
      await _storageService.saveCounter(_counter.value);
      print('Cache: Deferred save completed');
    });
  }
  
  Future<void> _backgroundSync() async {
    try {
      if (await _apiService.isConnected()) {
        await _apiService.updateCounterData(_counter.value);
        print('Cache: Background sync completed');
      }
    } catch (e) {
      print('Cache: Background sync error: $e');
    }
  }
  
  Future<void> _syncWithApi() async {
    try {
      if (await _apiService.isConnected()) {
        await _apiService.updateCounterData(_counter.value);
      }
    } catch (e) {
      print('Cache: API sync error: $e');
    }
  }
  
  @override
  void onClose() {
    _syncTimer?.cancel();
    super.onClose();
  }
}