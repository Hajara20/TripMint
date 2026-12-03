
// Imports Firebase packages
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Imports the expense model
import '../models/expense.dart';

// Handles expense database operations
class ExpenseService {

  // Creates a Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Retrieves the current user's expense collection
  CollectionReference<Map<String, dynamic>> get _expenses {

    // Retrieves the authenticated user
    final user = FirebaseAuth.instance.currentUser;

    // Checks whether the user is authenticated
    if (user == null) {
      throw StateError('User is not authenticated.');
    }

    // Returns the user's expense collection
    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('expenses');
  }

  // CREATE: Adds a new expense
  Future<void> addExpense(Expense expense) async {
    await _expenses.add(expense.toMap());
  }

  // READ: Retrieves expenses for a selected journey
  Stream<List<Expense>> getExpenses(String journeyId) {

    // Filters expenses using the journey ID
    return _expenses
        .where('journeyId', isEqualTo: journeyId)
        .snapshots()
        .map((snapshot) {

      // Converts Firestore records into expense objects
      final expenses = snapshot.docs.map((doc) {
        return Expense.fromMap(doc.id, doc.data());
      }).toList();

      // Sorts expenses from newest to oldest
      expenses.sort((a, b) => b.date.compareTo(a.date));

      // Returns the expense list
      return expenses;
    });
  }

  // UPDATE: Updates an existing expense
  Future<void> updateExpense(Expense expense) async {
    await _expenses.doc(expense.id).update(expense.toMap());
  }

  // DELETE: Removes an expense
  Future<void> deleteExpense(String expenseId) async {
    await _expenses.doc(expenseId).delete();
  }
}
