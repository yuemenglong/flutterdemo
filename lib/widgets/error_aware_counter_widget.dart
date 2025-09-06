import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../interfaces/counter_controller_interface.dart';
import '../controllers/error_demo_controller.dart';

class ErrorAwareCounterWidget extends StatelessWidget {
  const ErrorAwareCounterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ICounterController controller = Get.find<ICounterController>();
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Text(
          'You have pushed the button this many times:',
        ),
        Obx(() {
          if (controller.isLoading) {
            return const CircularProgressIndicator();
          }
          return Text(
            '${controller.counter}',
            style: Theme.of(context).textTheme.headlineMedium,
          );
        }),
        
        // 显示错误信息（如果是 ErrorDemoController）
        if (controller is ErrorDemoController)
          Obx(() {
            final errorController = controller as ErrorDemoController;
            if (errorController.errorMessage.isNotEmpty) {
              return Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  border: Border.all(color: Colors.orange),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.warning, color: Colors.orange),
                    const SizedBox(height: 8),
                    Text(
                      errorController.errorMessage,
                      style: const TextStyle(color: Colors.orange, fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          }),
          
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            FloatingActionButton(
              heroTag: "decrement",
              onPressed: controller.decrement,
              tooltip: 'Decrement',
              child: const Icon(Icons.remove),
            ),
            FloatingActionButton(
              heroTag: "reset",
              onPressed: controller.reset,
              tooltip: 'Reset',
              child: const Icon(Icons.refresh),
            ),
            FloatingActionButton(
              heroTag: "increment",
              onPressed: controller.increment,
              tooltip: 'Increment',
              child: const Icon(Icons.add),
            ),
          ],
        ),
        
        // 如果是ErrorDemoController，显示调试按钮
        if (controller is ErrorDemoController)
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: ElevatedButton.icon(
              onPressed: () {
                (controller as ErrorDemoController).demonstrateGetFindBehaviors();
              },
              icon: const Icon(Icons.bug_report),
              label: const Text('Run GetX Debug Demo'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}