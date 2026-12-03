
// Imports Cloud Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Defines the expense model
class Expense {

  // Stores the unique expense ID
  final String id;

  // Links the expense to a journey
  final String journeyId;

  // Stores the expense description
  final String description;

  // Stores the expense category
  final String category;

  // Stores the expense amount
  final double amount;

  // Stores the expense date
  final DateTime date;

  // Creates an expense object
  Expense({
    required this.id,
    required this.journeyId,
    required this.description,
    required this.category,
    required this.amount,
    required this.date,
  });

  // Converts the expense into Firestore data
  Map<String, dynamic> toMap() {
    return {
      'journeyId': journeyId,
      'description': description,
      'category': category,
      'amount': amount,
      'date': Timestamp.fromDate(date),
    };
  }

  // Converts Firestore data into an expense object
  factory Expense.fromMap(
      String id,
      Map<String, dynamic> data,
      ) {
    return Expense(
      id: id,
      journeyId: data['journeyId'] as String,
      description: data['description'] as String,
      category: data['category'] as String,
      amount: (data['amount'] as num).toDouble(),
      date: (data['date'] as Timestamp).toDate(),
    );
  }
}
