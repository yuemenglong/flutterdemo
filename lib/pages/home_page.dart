import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widgets/counter_widget.dart';
import '../widgets/error_aware_counter_widget.dart';
import '../interfaces/counter_controller_interface.dart';
import '../controllers/error_demo_controller.dart';
import 'settings_page.dart';
import 'chat_demo_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Flutter GetX Demo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chat),
            onPressed: () => Get.to(() => ChatDemoPage()),
            tooltip: '聊天异步竞态演示',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.to(() => const SettingsPage()),
          ),
        ],
      ),
      body: Center(
        child: _buildCounterWidget(),
      ),
    );
  }

  Widget _buildCounterWidget() {
    try {
      final controller = Get.find<ICounterController>();
      if (controller is ErrorDemoController) {
        return const ErrorAwareCounterWidget();
      }
      return const CounterWidget();
    } catch (e) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, color: Colors.red, size: 64),
            const SizedBox(height: 16),
            Text(
              'Controller not found!',
              style: Theme.of(Get.context!).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Error: $e',
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Get.to(() => const SettingsPage()),
              child: const Text('Go to Settings'),
            ),
          ],
        ),
      );
    }
  }
}