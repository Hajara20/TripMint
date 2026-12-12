
// Imports asynchronous stream functionality
import 'dart:async';

// Imports Flutter state management functionality
import 'package:flutter/foundation.dart';

// Imports Cloud Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Imports the expense model
import '../models/expense.dart';

// Imports the expense service
import '../services/expense_service.dart';

// Manages expense data and application state
class ExpenseProvider extends ChangeNotifier {

  // Creates the expense service
  final ExpenseService _service = ExpenseService();

  // Stores the expense records
  List<Expense> _expenses = [];

  // Stores the loading status
  bool _isLoading = false;

  // Stores the error message
  String? _errorMessage;

  // Stores whether data comes from the local cache
  bool _isFromCache = true;

  // Stores whether changes are awaiting synchronisation
  bool _hasPendingWrites = false;

  // Stores the Firestore stream subscription
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
  _subscription;

  // Returns the expense records
  List<Expense> get expenses => List.unmodifiable(_expenses);

  // Returns the loading status
  bool get isLoading => _isLoading;

  // Returns the error message
  String? get errorMessage => _errorMessage;

  // Returns the local cache status
  bool get isFromCache => _isFromCache;

  // Returns the pending synchronisation status
  bool get hasPendingWrites => _hasPendingWrites;

  // Calculates the total expenses
  double get totalExpenses {

    // Stores the total expense amount
    double total = 0;

    // Goes through each expense
    for (final expense in _expenses) {

      // Adds the expense amount to the total
      total += expense.amount;
    }

    // Returns the calculated total
    return total;
  }

  // Loads expenses belonging to the selected journey
  void loadExpenses(String journeyId) {

    // Cancels the previous subscription
    _subscription?.cancel();

    // Clears previously loaded expenses
    _expenses = [];

    // Enables the loading indicator
    _isLoading = true;

    // Clears previous errors
    _errorMessage = null;

    // Resets the synchronisation status
    _isFromCache = true;
    _hasPendingWrites = false;

    // Updates the application screen
    notifyListeners();

    // Listens for Firestore updates
    _subscription = _service.getExpenses(journeyId).listen(

          (snapshot) {

        // Converts Firestore documents into expense objects
        _expenses = snapshot.docs.map((doc) {

          return Expense.fromMap(
            doc.id,
            doc.data(),
          );

        }).toList();

        // Sorts expenses from newest to oldest
        _expenses.sort(
              (a, b) => b.date.compareTo(a.date),
        );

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
        debugPrint('Unable to load expenses: $error');

        // Stores a user-friendly error message
        _errorMessage = 'Unable to load expenses.';

        // Stops the loading indicator
        _isLoading = false;

        // Updates the application screens
        notifyListeners();
      },
    );
  }

  // Creates a new expense
  Future<void> addExpense(Expense expense) async {

    await _service.addExpense(expense);
  }

  // Updates an existing expense
  Future<void> updateExpense(Expense expense) async {

    await _service.updateExpense(expense);
  }

  // Deletes an existing expense
  Future<void> deleteExpense(String expenseId) async {

    await _service.deleteExpense(expenseId);
  }

  // Releases resources when the provider is removed
  @override
  void dispose() {

    // Cancels the Firestore subscription
    _subscription?.cancel();

    super.dispose();
  }
}
