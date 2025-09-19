import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/plant.dart';

final plantProvider = StateNotifierProvider<PlantNotifier, PlantState>((ref) {
  return PlantNotifier();
});

class PlantState {
  final List<Plant> plants;
  final bool loading;

  PlantState({this.plants = const [], this.loading = false});

  PlantState copyWith({
    List<Plant>? plants,
    bool? loading,
  }) {
    return PlantState(
      plants: plants ?? this.plants,
      loading: loading ?? this.loading,
    );
  }
}

class PlantNotifier extends StateNotifier<PlantState> {
  PlantNotifier() : super(PlantState());

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ImageLabeler _imageLabeler = GoogleMlKit.vision.imageLabeler();
  final ImagePicker _picker = ImagePicker();

  Future<void> addPlant() async {
    state = state.copyWith(loading: true);

    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image == null) {
      state = state.copyWith(loading: false);
      return;
    }

    final Position position = await Geolocator.getCurrentPosition();
    final inputImage = InputImage.fromFilePath(image.path);
    final List<ImageLabel> labels = await _imageLabeler.processImage(inputImage);

    if (labels.isNotEmpty) {
      final String plantName = labels.first.label;
      final Plant newPlant = Plant(
        id: DateTime.now().toString(),
        name: plantName,
        imageUrl: image.path,
        date: DateTime.now(),
        location: GeoPoint(position.latitude, position.longitude),
      );
      final plants = List<Plant>.from(state.plants)..add(newPlant);
      state = state.copyWith(plants: plants);
      await _firestore.collection('plants').add(newPlant.toFirestore());
    }

    state = state.copyWith(loading: false);
  }

  Future<void> fetchPlants() async {
    state = state.copyWith(loading: true);

    final QuerySnapshot snapshot = await _firestore.collection('plants').get();
    final plants = snapshot.docs.map((doc) => Plant.fromFirestore(doc)).toList();
    state = state.copyWith(plants: plants);

    state = state.copyWith(loading: false);
  }
}
