import 'package:cloud_firestore/cloud_firestore.dart';

class Plant {
  final String id;
  final String name;
  final String imageUrl;
  final DateTime date;
  final GeoPoint location;

  Plant({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.date,
    required this.location,
  });

  factory Plant.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;;
    return Plant(
      id: doc.id,
      name: data['name'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      date: (data['date'] as Timestamp).toDate(),
      location: data['location'] as GeoPoint,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'imageUrl': imageUrl,
      'date': date,
      'location': location,
    };
  }
}
