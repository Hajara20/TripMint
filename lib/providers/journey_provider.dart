
// Imports Dart stream subscription support
import 'dart:async';

// Imports Flutter state management components
import 'package:flutter/foundation.dart';

// Imports the journey model
import '../models/journey.dart';

// Imports the journey service
import '../services/journey_service.dart';

// Manages journey data and application state
class JourneyProvider extends ChangeNotifier {

  // Creates an instance of the journey service
  final JourneyService _journeyService = JourneyService();

  // Stores the list of journeys
  List<Journey> _journeys = [];

  // Tracks the loading status
  bool _isLoading = true;

  // Stores database error messages
  String? _errorMessage;

  // Stores the database stream subscription
  StreamSubscription<List<Journey>>? _subscription;

  // Provides access to the journey list
  List<Journey> get journeys => List.unmodifiable(_journeys);

  // Provides access to the loading status
  bool get isLoading => _isLoading;

  // Provides access to error messages
  String? get errorMessage => _errorMessage;

  // Returns the total number of journeys
  int get totalJourneys => _journeys.length;

  // Calculates the total planned travel budget
  double get totalBudget {

    // Stores the calculated total
    double total = 0;

    // Adds the budget of each journey
    for (final journey in _journeys) {
      total += journey.budget;
    }

    // Returns the calculated budget
    return total;
  }

  // Loads journeys when the provider is created
  JourneyProvider() {
    loadJourneys();
  }

  // READ - Listens for journey data changes
  void loadJourneys() {

    // Cancels any previous subscription
    _subscription?.cancel();

    // Listens to the Firestore journey collection
    _subscription = _journeyService.getJourneys().listen(

          (journeys) {

        // Updates the journey list
        _journeys = journeys;

        // Stops the loading indicator
        _isLoading = false;

        // Clears previous loading errors
        _errorMessage = null;

        // Updates the connected screens
        notifyListeners();
      },

      onError: (Object error) {

        // Logs the database error for debugging
        debugPrint('Unable to load journeys: $error');

        // Stores a user-friendly error message
        _errorMessage = 'Unable to load journeys. Please try again.';

        // Stops the loading indicator
        _isLoading = false;

        // Updates the connected screens
        notifyListeners();
      },
    );
  }

  // CREATE - Adds a new journey
  Future<void> addJourney(Journey journey) async {
    await _journeyService.addJourney(journey);
  }

  // UPDATE - Updates an existing journey
  Future<void> updateJourney(Journey journey) async {
    await _journeyService.updateJourney(journey);
  }

  // DELETE - Removes a journey
  Future<void> deleteJourney(String journeyId) async {
    await _journeyService.deleteJourney(journeyId);
  }

  // Releases resources when the provider is removed
  @override
  void dispose() {

    // Cancels the database subscription
    _subscription?.cancel();

    // Disposes the provider
    super.dispose();
  }
}
