// Imports Cloud Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Imports Firebase Authentication
import 'package:firebase_auth/firebase_auth.dart';

// Imports the journey model
import '../models/journey.dart';

// Manages journey database operations
class JourneyService {
  // Creates a Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Retrieves the current user's journey collection
  CollectionReference<Map<String, dynamic>> get _journeys {
    // Retrieves the authenticated user
    final user = FirebaseAuth.instance.currentUser;

    // Checks whether the user is authenticated
    if (user == null) {
      throw StateError('User is not authenticated.');
    }

    // Retrieves the user's unique ID
    final uid = user.uid;

    // Returns the user's journey collection
    return _firestore.collection('users').doc(uid).collection('journeys');
  }

  // Creates a new journey
  Future<void> addJourney(Journey journey) async {
    // Saves the journey in Firestore
    await _journeys.add(journey.toMap());
  }

  // Retrieves journeys and synchronisation metadata
  Stream<QuerySnapshot<Map<String, dynamic>>> getJourneys() {
    // Retrieves journeys in descending creation order
    return _journeys
        .orderBy('createdAt', descending: true)
        // Includes changes to synchronisation metadata
        .snapshots(includeMetadataChanges: true);
  }

  // Updates an existing journey
  Future<void> updateJourney(Journey journey) async {
    // Updates the selected journey document
    await _journeys.doc(journey.id).update(journey.toMap());
  }

  // Updates only the budget of a selected journey
  Future<void> updateBudget(String journeyId, double budget) async {
    // Checks whether the budget is valid
    if (!budget.isFinite || budget <= 0) {
      throw StateError('Enter a valid budget.');
    }

    // Updates only the budget field to reduce data conflicts
    await _journeys.doc(journeyId).update({'budget': budget});
  }

  // Deletes a journey after checking associated expenses
  Future<void> deleteJourney(String journeyId) async {
    // Retrieves the authenticated user
    final user = FirebaseAuth.instance.currentUser;

    // Checks whether the user is authenticated
    if (user == null) {
      throw StateError('User is not authenticated.');
    }

    // Checks whether the journey has associated expenses
    final expenses = await _firestore
        .collection('users')
        .doc(user.uid)
        .collection('expenses')
        .where('journeyId', isEqualTo: journeyId)
        .limit(1)
        .get(const GetOptions(source: Source.server));

    // Prevents deletion if associated expenses exist
    if (expenses.docs.isNotEmpty) {
      throw StateError(
        'Remove associated expenses before deleting this journey.',
      );
    }

    // Deletes the journey if no expenses exist
    await _journeys.doc(journeyId).delete();
  }
}
