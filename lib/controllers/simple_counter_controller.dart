import 'package:get/get.dart';
import '../interfaces/counter_controller_interface.dart';

class SimpleCounterController extends GetxController implements ICounterController {
  final RxInt _counter = 0.obs;
  
  @override
  int get counter => _counter.value;
  
  @override
  bool get isLoading => false;
  
  @override
  Future<void> increment() async {
    _counter.value++;
    print('Simple: Counter incremented to ${_counter.value}');
  }
  
  @override
  Future<void> decrement() async {
    if (_counter.value > 0) {
      _counter.value--;
      print('Simple: Counter decremented to ${_counter.value}');
    }
  }
  
  @override
  Future<void> reset() async {
    _counter.value = 0;
    print('Simple: Counter reset to 0');
  }
}