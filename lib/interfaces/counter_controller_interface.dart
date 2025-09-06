abstract class ICounterController {
  int get counter;
  bool get isLoading;
  
  Future<void> increment();
  Future<void> decrement();
  Future<void> reset();
  
  void dispose();
}