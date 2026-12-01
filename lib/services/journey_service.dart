
// Imports Cloud Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Imports Firebase Authentication
import 'package:firebase_auth/firebase_auth.dart';

// Imports the journey data model
import '../models/journey.dart';

// Handles journey database operations
class JourneyService {

  // Creates a Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Returns the current user's journey collection
  CollectionReference<Map<String, dynamic>> get _journeys {

    // Gets the current authenticated user
    // Gets the current authenticated user
    final user = FirebaseAuth.instance.currentUser;

// Prevents unauthenticated database access
    if (user == null) {
      throw StateError('User is not authenticated.');
    }

// Gets the authenticated user's unique ID
    final uid = user.uid;

    // Returns the user's personal journey collection
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('journeys');
  }

  // CREATE - Saves a new journey
  Future<void> addJourney(Journey journey) async {

    // Creates a document with an automatically generated ID
    await _journeys.add(journey.toMap());
  }

  // READ - Retrieves journeys and listens for changes
  Stream<List<Journey>> getJourneys() {

    // Retrieves journeys ordered by creation date
    return _journeys
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {

      // Converts Firestore documents into journey objects
      return snapshot.docs.map((doc) {

        // Creates a journey using the document ID and data
        return Journey.fromMap(doc.id, doc.data());

      }).toList();
    });
  }

  // UPDATE - Updates an existing journey
  Future<void> updateJourney(Journey journey) async {

    // Finds the journey using its ID and updates its data
    await _journeys
        .doc(journey.id)
        .update(journey.toMap());
  }

  // DELETE - Removes an existing journey
  Future<void> deleteJourney(String journeyId) async {

    // Finds and deletes the selected journey
    await _journeys.doc(journeyId).delete();
  }
}
