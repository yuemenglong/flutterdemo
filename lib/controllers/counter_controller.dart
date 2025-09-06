import 'package:get/get.dart';

class CounterController extends GetxController {
  final RxInt _counter = 0.obs;
  
  int get counter => _counter.value;
  
  void increment() {
    _counter.value++;
  }
  
  void decrement() {
    if (_counter.value > 0) {
      _counter.value--;
    }
  }
  
  void reset() {
    _counter.value = 0;
  }
}