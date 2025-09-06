import 'package:get/get.dart';
import '../controllers/advanced_counter_controller.dart';
import '../interfaces/storage_interface.dart';
import '../interfaces/api_interface.dart';
import '../interfaces/counter_controller_interface.dart';
import '../services/hive_storage_service.dart';
import '../services/graphql_api_service.dart';

class DevBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IStorageService>(() => HiveStorageService());
    
    Get.lazyPut<IApiService>(() => GraphQLApiService());
    
    Get.lazyPut<ICounterController>(() => AdvancedCounterController());
  }
}