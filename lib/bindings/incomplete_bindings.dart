import 'package:get/get.dart';
import '../controllers/error_demo_controller.dart';
import '../interfaces/counter_controller_interface.dart';
import '../interfaces/storage_interface.dart';
import '../services/mock_storage_service.dart';

class IncompleteBindings extends Bindings {
  @override
  void dependencies() {
    // 故意只注册部分依赖，用于演示缺失依赖时的行为
    Get.lazyPut<IStorageService>(() => MockStorageService());
    
    // 注意：这里故意不注册 IApiService
    // Get.lazyPut<IApiService>(() => MockApiService());
    
    Get.lazyPut<ICounterController>(() => ErrorDemoController());
  }
}