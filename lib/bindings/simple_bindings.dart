import 'package:get/get.dart';
import '../controllers/simple_counter_controller.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';
import '../services/mock_storage_service.dart';
import '../services/mock_api_service.dart';

class SimpleBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IStorageService>(() => MockStorageService());
    
    Get.lazyPut<IApiService>(() => MockApiService());
    
    Get.lazyPut<ICounterController>(() => SimpleCounterController());
  }
}