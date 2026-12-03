
// Imports stream subscription support
import 'dart:async';

// Imports state management support
import 'package:flutter/foundation.dart';

// Imports the model and service
import '../models/expense.dart';
import '../services/expense_service.dart';

// Manages expense state
class ExpenseProvider extends ChangeNotifier {

  // Creates an expense service instance
  final ExpenseService _service = ExpenseService();

  // Stores the expense records
  List<Expense> _expenses = [];

  // Stores the loading status
  bool _isLoading = false;

  // Stores error messages
  String? _errorMessage;

  // Stores the database subscription
  StreamSubscription<List<Expense>>? _subscription;

  // Provides access to expenses
  List<Expense> get expenses => List.unmodifiable(_expenses);

  // Provides access to the loading status
  bool get isLoading => _isLoading;

  // Provides access to error messages
  String? get errorMessage => _errorMessage;

  // Calculates total expenses
  double get totalExpenses {

    // Creates a variable to store the total
    double total = 0;

    // Adds each expense amount to the total
    for (final expense in _expenses) {
      total += expense.amount;
    }

    // Returns the calculated total
    return total;
  }

  // Loads expenses for the selected journey
  void loadExpenses(String journeyId) {

    // Cancels the previous subscription
    _subscription?.cancel();

    // Clears previous journey expenses
    _expenses = [];

    // Updates the loading status
    _isLoading = true;
    _errorMessage = null;

    // Updates the user interface
    notifyListeners();

    // Listens for database changes
    _subscription = _service.getExpenses(journeyId).listen(

          (expenses) {

        // Updates the expense list
        _expenses = expenses;

        // Stops the loading indicator
        _isLoading = false;
        _errorMessage = null;

        // Refreshes the user interface
        notifyListeners();
      },

      // Handles database errors
      onError: (Object error) {

        // Logs the error
        debugPrint('Unable to load expenses: $error');

        // Updates the error and loading status
        _errorMessage = 'Unable to load expenses.';
        _isLoading = false;

        // Refreshes the user interface
        notifyListeners();
      },
    );
  }

  // Adds an expense
  Future<void> addExpense(Expense expense) async {
    await _service.addExpense(expense);
  }

  // Updates an expense
  Future<void> updateExpense(Expense expense) async {
    await _service.updateExpense(expense);
  }

  // Deletes an expense
  Future<void> deleteExpense(String expenseId) async {
    await _service.deleteExpense(expenseId);
  }

  // Releases resources when the provider is closed
  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
