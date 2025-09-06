import 'package:get/get.dart';
import '../controllers/simple_counter_controller.dart';
import '../interfaces/counter_controller_interface.dart';

class SimpleBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ICounterController>(() => SimpleCounterController());
  }
}