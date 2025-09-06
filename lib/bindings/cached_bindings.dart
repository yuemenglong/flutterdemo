import 'package:get/get.dart';
import '../controllers/cached_counter_controller.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';
import '../services/shared_prefs_storage_service.dart';
import '../services/rest_api_service.dart';

class CachedBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IStorageService>(() => SharedPrefsStorageService());
    
    Get.lazyPut<IApiService>(() => RestApiService());
    
    Get.lazyPut<ICounterController>(() => CachedCounterController());
  }
}