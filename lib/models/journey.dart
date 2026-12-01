
// Imports Firestore for timestamp conversion
import 'package:cloud_firestore/cloud_firestore.dart';

// Defines the structure of a journey
class Journey {

  // Stores the unique journey ID
  final String id;

  // Stores the journey title
  final String title;

  // Stores the travel destination
  final String destination;

  // Stores the journey start date
  final DateTime startDate;

  // Stores the journey end date
  final DateTime endDate;

  // Stores the planned travel budget
  final double budget;

  // Stores additional journey information
  final String description;

  // Stores the record creation date
  final DateTime createdAt;

  // Constructor used to create a journey object
  Journey({
    required this.id,
    required this.title,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.budget,
    required this.description,
    required this.createdAt,
  });

  // Converts a journey object into Firestore data
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'destination': destination,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'budget': budget,
      'description': description,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Converts Firestore data into a journey object
  factory Journey.fromMap(
      String id,
      Map<String, dynamic> data,
      ) {
    return Journey(
      id: id,
      title: data['title'] as String,
      destination: data['destination'] as String,
      startDate: (data['startDate'] as Timestamp).toDate(),
      endDate: (data['endDate'] as Timestamp).toDate(),
      budget: (data['budget'] as num).toDouble(),
      description: data['description'] as String,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}
