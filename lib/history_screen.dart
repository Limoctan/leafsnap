import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:myapp/plant_provider.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plantState = ref.watch(plantProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
      ),
      body: plantState.loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: plantState.plants.length,
              itemBuilder: (context, index) {
                final plant = plantState.plants[index];
                return ListTile(
                  leading: Image.file(File(plant.imageUrl)),
                  title: Text(plant.name),
                  subtitle: Text(
                      '${plant.date}\nLat: ${plant.location.latitude}, Lng: ${plant.location.longitude}'),
                );
              },
            ),
    );
  }
}
