
// Imports Cloud Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Imports Firebase Authentication
import 'package:firebase_auth/firebase_auth.dart';

// Imports the expense model
import '../models/expense.dart';

// Manages expense database operations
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

  // Creates a new expense
  Future<void> addExpense(Expense expense) async {

    // Saves the expense in Firestore
    await _expenses.add(expense.toMap());
  }

  // Retrieves expenses and synchronisation metadata
  Stream<QuerySnapshot<Map<String, dynamic>>> getExpenses(
      String journeyId,
      ) {

    // Retrieves expenses belonging to the selected journey
    return _expenses
        .where('journeyId', isEqualTo: journeyId)

    // Includes synchronisation metadata changes
        .snapshots(includeMetadataChanges: true);
  }

  // Updates an existing expense
  Future<void> updateExpense(Expense expense) async {

    // Updates the selected expense document
    await _expenses
        .doc(expense.id)
        .update(expense.toMap());
  }

  // Deletes an existing expense
  Future<void> deleteExpense(String expenseId) async {

    // Deletes the selected expense document
    await _expenses.doc(expenseId).delete();
  }
}
