// Imports asynchronous stream functionality
import 'dart:async';

// Imports Flutter state management functionality
import 'package:flutter/foundation.dart';

// Imports Cloud Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Imports the journey model
import '../models/journey.dart';

// Imports the journey service
import '../services/journey_service.dart';

// Manages journey data and application state
class JourneyProvider extends ChangeNotifier {
  // Creates the journey service
  final JourneyService _journeyService = JourneyService();

  // Stores the available journeys
  List<Journey> _journeys = [];

  // Stores the loading status
  bool _isLoading = true;

  // Stores the error message
  String? _errorMessage;

  // Stores whether data comes from the local cache
  bool _isFromCache = true;

  // Stores whether changes are awaiting synchronisation
  bool _hasPendingWrites = false;

  // Stores the Firestore stream subscription
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _subscription;

  // Returns the journey list
  List<Journey> get journeys => List.unmodifiable(_journeys);

  // Returns the loading status
  bool get isLoading => _isLoading;

  // Returns the error message
  String? get errorMessage => _errorMessage;

  // Returns the cache status
  bool get isFromCache => _isFromCache;

  // Returns the pending synchronisation status
  bool get hasPendingWrites => _hasPendingWrites;

  // Returns the total number of journeys
  int get totalJourneys => _journeys.length;

  // Calculates the total travel budget
  double get totalBudget {
    // Stores the total budget
    double total = 0;

    // Goes through each journey
    for (final journey in _journeys) {
      // Adds the journey budget to the total
      total += journey.budget;
    }

    // Returns the calculated budget
    return total;
  }

  // Loads journeys when the provider is created
  JourneyProvider() {
    loadJourneys();
  }

  // Retrieves journeys from Firestore
  void loadJourneys() {
    // Cancels the previous subscription
    _subscription?.cancel();

    // Listens for Firestore updates
    _subscription = _journeyService.getJourneys().listen(
      (snapshot) {
        // Converts Firestore documents into journey objects
        _journeys = snapshot.docs.map((doc) {
          return Journey.fromMap(doc.id, doc.data());
        }).toList();

        // Retrieves the local cache status
        _isFromCache = snapshot.metadata.isFromCache;

        // Retrieves the pending synchronisation status
        _hasPendingWrites = snapshot.metadata.hasPendingWrites;

        // Stops the loading indicator
        _isLoading = false;

        // Clears previous error messages
        _errorMessage = null;

        // Updates the application screens
        notifyListeners();
      },

      // Handles database errors
      onError: (Object error) {
        // Displays the error in the debug console
        debugPrint('Unable to load journeys: $error');

        // Stores a user-friendly error message
        _errorMessage = 'Unable to load journeys. Please try again.';

        // Stops the loading indicator
        _isLoading = false;

        // Updates the application screens
        notifyListeners();
      },
    );
  }

  // Creates a new journey
  Future<void> addJourney(Journey journey) async {
    // Sends the new journey to the service
    await _journeyService.addJourney(journey);
  }

  // Updates an existing journey
  Future<void> updateJourney(Journey journey) async {
    // Sends the updated journey to the service
    await _journeyService.updateJourney(journey);
  }

  // Updates only the budget of a selected journey
  Future<void> updateBudget(String journeyId, double budget) async {
    // Sends the updated budget to the journey service
    await _journeyService.updateBudget(journeyId, budget);
  }

  // Deletes an existing journey
  Future<void> deleteJourney(String journeyId) async {
    // Sends the deletion request to the service
    await _journeyService.deleteJourney(journeyId);
  }

  // Releases resources when the provider is removed
  @override
  void dispose() {
    // Cancels the Firestore subscription
    _subscription?.cancel();

    super.dispose();
  }
}
