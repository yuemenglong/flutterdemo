import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';
import '../services/offline_storage_service.dart';
import '../services/offline_api_service.dart';

class OfflineBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IStorageService>(() => OfflineStorageService());
    
    Get.lazyPut<IApiService>(() => OfflineApiService());
    
    Get.lazyPut<ICounterController>(() => CounterController());
  }
}