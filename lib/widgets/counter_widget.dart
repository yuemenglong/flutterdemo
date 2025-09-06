import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../interfaces/counter_controller_interface.dart';

class CounterWidget extends StatelessWidget {
  const CounterWidget({super.key});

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
      ],
    );
  }
}