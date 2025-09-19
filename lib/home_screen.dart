import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/history_screen.dart';
import 'package:myapp/plant_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantState = ref.watch(plantProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Identifier'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: plantState.loading
            ? const CircularProgressIndicator()
            : const Text('Press the button to identify a plant'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(plantProvider.notifier).addPlant();
        },
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
