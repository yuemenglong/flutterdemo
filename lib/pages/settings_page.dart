import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../bindings/app_bindings.dart';
import '../bindings/dev_bindings.dart';
import '../bindings/simple_bindings.dart';
import '../bindings/cached_bindings.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Controller Implementation Settings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Controller Implementation',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              title: const Text('Basic Counter'),
              subtitle: const Text('Standard implementation with storage + API'),
              leading: const Icon(Icons.cloud),
              onTap: () => _switchToBinding(() => AppBindings(), 'Basic Counter'),
            ),
            const Divider(),
            ListTile(
              title: const Text('Advanced Counter'),
              subtitle: const Text('Enhanced with status tracking + sync'),
              leading: const Icon(Icons.developer_mode),
              onTap: () => _switchToBinding(() => DevBindings(), 'Advanced Counter'),
            ),
            const Divider(),
            ListTile(
              title: const Text('Simple Counter'),
              subtitle: const Text('Minimal implementation, no external deps'),
              leading: const Icon(Icons.lightbulb_outline),
              onTap: () => _switchToBinding(() => SimpleBindings(), 'Simple Counter'),
            ),
            const Divider(),
            ListTile(
              title: const Text('Cached Counter'),
              subtitle: const Text('Memory cache + auto-sync + deferred writes'),
              leading: const Icon(Icons.cached),
              onTap: () => _switchToBinding(() => CachedBindings(), 'Cached Counter'),
            ),
            const SizedBox(height: 40),
            const Text(
              'This demonstrates GetX dependency injection with Controller interface segregation. The UI remains unchanged while switching between different Controller implementations at runtime.',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  void _switchToBinding(Bindings Function() bindingFactory, String name) {
    Get.deleteAll();
    bindingFactory().dependencies();
    Get.snackbar(
      'Controller Switched',
      'Now using: $name',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}