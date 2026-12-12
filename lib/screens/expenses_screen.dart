
// Imports Flutter components
import 'package:material_ui/material_ui.dart';

// Imports Provider
import 'package:provider/provider.dart';

// Imports models and providers
import '../models/expense.dart';
import '../providers/expense_provider.dart';
import '../providers/journey_provider.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Imports the synchronisation status widget
import '../widgets/sync_status.dart';

// Creates the expenses screen
class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

// Manages the expenses screen
class _ExpensesScreenState extends State<ExpensesScreen> {

  // Stores the selected journey ID
  String? _selectedJourneyId;

  // Opens the expense form
  Future<void> _openExpenseForm({Expense? expense}) async {

    // Checks whether a journey is selected
    if (_selectedJourneyId == null) return;

    // Retrieves the expense provider
    final provider = context.read<ExpenseProvider>();

    // Opens the expense form
    final result = await showDialog<Expense>(
      context: context,
      builder: (context) => ExpenseForm(
        journeyId: _selectedJourneyId!,
        expense: expense,
      ),
    );

    // Stops if the form is cancelled
    if (result == null || !mounted) return;

    try {

      // Adds a new expense
      if (expense == null) {
        await provider.addExpense(result);
      } else {

        // Updates an existing expense
        await provider.updateExpense(result);
      }

      // Checks whether the screen is still available
      if (!mounted) return;

      // Displays a confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Expense saved successfully.'),
        ),
      );

    } catch (e) {

      // Logs the error
      debugPrint('Unable to save expense: $e');

      if (!mounted) return;

      // Displays an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to save expense.'),
        ),
      );
    }
  }

  // Deletes an expense
  Future<void> _deleteExpense(Expense expense) async {

    // Retrieves the expense provider
    final provider = context.read<ExpenseProvider>();

    // Requests confirmation before deleting
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(

        // Displays the confirmation title
        title: const Text('Delete Expense'),

        // Displays the selected expense description
        content: Text('Delete ${expense.description}?'),

        actions: [

          // Cancels the deletion
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),

          // Confirms the deletion
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    // Stops if deletion is cancelled
    if (confirmed != true || !mounted) return;

    try {

      // Deletes the expense
      await provider.deleteExpense(expense.id);

      if (!mounted) return;

      // Displays a confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Expense deleted successfully.'),
        ),
      );

    } catch (e) {

      // Logs the error
      debugPrint('Unable to delete expense: $e');

      if (!mounted) return;

      // Displays an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to delete expense.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    // Retrieves the available journeys
    final journeys = context.watch<JourneyProvider>().journeys;

    // Retrieves expense data
    final provider = context.watch<ExpenseProvider>();

    // Checks whether the selected journey still exists
    final hasSelection = journeys.any(
          (journey) => journey.id == _selectedJourneyId,
    );

    return Scaffold(

      // Displays the screen title
      appBar: AppBar(
        title: const Text('Travel Expenses'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Displays the selection heading
            const Text(
              'Select Journey',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),

            const SizedBox(height: 12),

            // Displays the journey dropdown
            DropdownButtonFormField<String>(

              // Updates the dropdown when the selection changes
              key: ValueKey(
                hasSelection ? _selectedJourneyId : null,
              ),

              // Displays the currently selected journey
              initialValue:
              hasSelection ? _selectedJourneyId : null,

              isExpanded: true,

              // Sets the dropdown appearance
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              hint: const Text('Choose a journey'),

              // Creates the dropdown options
              items: journeys.map((journey) {

                return DropdownMenuItem<String>(
                  value: journey.id,
                  child: Text(
                    journey.title,
                    overflow: TextOverflow.ellipsis,
                  ),
                );

              }).toList(),

              // Loads expenses for the selected journey
              onChanged: (value) {

                // Updates the selected journey
                setState(() {
                  _selectedJourneyId = value;
                });

                // Retrieves the selected journey's expenses
                if (value != null) {
                  provider.loadExpenses(value);
                }
              },
            ),

            const SizedBox(height: 16),

            // Displays the expense synchronisation status
            if (hasSelection &&
                !provider.isLoading &&
                provider.errorMessage == null)
              SyncStatus(
                isFromCache: provider.isFromCache,
                hasPendingWrites: provider.hasPendingWrites,
              ),

            const SizedBox(height: 16),

            // Displays the total expense card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              // Sets the expense card appearance
              decoration: BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Displays the expense card heading
                  const Text(
                    'Total Expenses',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Displays the calculated total
                  Text(
                    !hasSelection
                        ? 'LKR 0.00'
                        : provider.isLoading ||
                        provider.errorMessage != null
                        ? 'Unavailable'
                        : 'LKR ${provider.totalExpenses.toStringAsFixed(2)}',

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Displays the expense list
            Expanded(

              // Checks whether a journey is selected
              child: !hasSelection
                  ? const Center(
                child: Text(
                  'Select a journey to view expenses.',
                ),
              )

              // Displays expenses for the selected journey
                  : _buildExpenseList(provider),
            ),
          ],
        ),
      ),

      // Displays the add expense button
      floatingActionButton: !hasSelection
          ? null
          : FloatingActionButton.extended(

        // Sets the button colours
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,

        // Opens the expense form
        onPressed: () => _openExpenseForm(),

        // Displays the button icon
        icon: const Icon(Icons.add),

        // Displays the button label
        label: const Text('Add Expense'),
      ),
    );
  }

  // Builds the expense list
  Widget _buildExpenseList(ExpenseProvider provider) {

    // Displays the loading indicator
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Displays database errors
    if (provider.errorMessage != null) {

      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Displays the error message
            Text(provider.errorMessage!),

            // Allows the user to retry
            TextButton(
              onPressed: () {
                provider.loadExpenses(_selectedJourneyId!);
              },
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    // Displays an empty state
    if (provider.expenses.isEmpty) {

      return const Center(
        child: Text('No expenses recorded yet.'),
      );
    }

    // Displays saved expenses
    return ListView.builder(

      // Prevents the floating button from covering expenses
      padding: const EdgeInsets.only(bottom: 80),

      // Retrieves the number of expenses
      itemCount: provider.expenses.length,

      itemBuilder: (context, index) {

        // Retrieves the expense
        final expense = provider.expenses[index];

        // Formats the expense date
        final date = MaterialLocalizations.of(context)
            .formatShortDate(expense.date);

        // Creates the expense card
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 12),

          child: ListTile(

            // Displays the expense icon
            leading: const Icon(
              Icons.receipt_long,
              color: AppTheme.secondaryColor,
            ),

            // Displays the expense description
            title: Text(expense.description),

            // Displays the category, date and amount
            subtitle: Text(
              '${expense.category} | $date\n'
                  'LKR ${expense.amount.toStringAsFixed(2)}',
            ),

            isThreeLine: true,

            // Displays edit and delete options
            trailing: PopupMenuButton<String>(

              // Handles the selected option
              onSelected: (value) {

                // Opens the form to edit the expense
                if (value == 'edit') {
                  _openExpenseForm(expense: expense);
                }

                // Opens the deletion confirmation
                if (value == 'delete') {
                  _deleteExpense(expense);
                }
              },

              // Creates the menu options
              itemBuilder: (context) => const [

                PopupMenuItem(
                  value: 'edit',
                  child: Text('Edit'),
                ),

                PopupMenuItem(
                  value: 'delete',
                  child: Text('Delete'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Creates the expense form
class ExpenseForm extends StatefulWidget {

  // Stores the selected journey ID
  final String journeyId;

  // Stores an existing expense when editing
  final Expense? expense;

  const ExpenseForm({
    super.key,
    required this.journeyId,
    this.expense,
  });

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

// Manages the expense form
class _ExpenseFormState extends State<ExpenseForm> {

  // Creates the form validation key
  final _formKey = GlobalKey<FormState>();

  // Creates text controllers
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();

  // Stores available expense categories
  final List<String> _categories = [
    'Food',
    'Transport',
    'Accommodation',
    'Shopping',
    'Activities',
    'Other',
  ];

  // Stores the selected category
  String _category = 'Food';

  // Stores the selected date
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();

    // Retrieves the existing expense
    final expense = widget.expense;

    // Loads existing values when editing
    if (expense != null) {

      _descriptionController.text = expense.description;

      _amountController.text =
          expense.amount.toStringAsFixed(2);

      _category = expense.category;

      _date = expense.date;
    }
  }

  // Opens the date picker
  Future<void> _selectDate() async {

    // Allows the user to select a date
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    // Updates the selected date
    if (selectedDate != null && mounted) {

      setState(() {
        _date = selectedDate;
      });
    }
  }

  // Validates and saves the expense
  void _saveExpense() {

    // Checks whether the form is valid
    if (!_formKey.currentState!.validate()) return;

    // Creates an expense object
    final expense = Expense(

      // Retains the existing ID when editing
      id: widget.expense?.id ?? '',

      // Associates the expense with a journey
      journeyId: widget.journeyId,

      // Retrieves the expense description
      description: _descriptionController.text.trim(),

      // Retrieves the selected category
      category: _category,

      // Converts the amount into a decimal number
      amount: double.parse(
        _amountController.text.trim(),
      ),

      // Retrieves the selected date
      date: _date,
    );

    // Returns the expense to the screen
    Navigator.pop(context, expense);
  }

  @override
  Widget build(BuildContext context) {

    return AlertDialog(

      // Displays the appropriate form title
      title: Text(
        widget.expense == null
            ? 'Add Expense'
            : 'Edit Expense',
      ),

      // Allows the form to scroll
      content: SingleChildScrollView(

        child: Form(
          key: _formKey,

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // Collects the expense description
              TextFormField(
                controller: _descriptionController,

                decoration: const InputDecoration(
                  labelText: 'Description',
                ),

                // Validates the description
                validator: (value) {

                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Enter a description';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 12),

              // Collects the expense amount
              TextFormField(
                controller: _amountController,

                // Displays a numeric keyboard
                keyboardType:
                const TextInputType.numberWithOptions(
                  decimal: true,
                ),

                decoration: const InputDecoration(
                  labelText: 'Amount',
                  prefixText: 'LKR ',
                ),

                // Validates the expense amount
                validator: (value) {

                  // Attempts to convert the input into a number
                  final amount = double.tryParse(
                    value?.trim() ?? '',
                  );

                  // Rejects invalid or non-positive amounts
                  if (amount == null ||
                      !amount.isFinite ||
                      amount <= 0) {
                    return 'Enter a valid amount';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 12),

              // Displays the expense categories
              DropdownButtonFormField<String>(
                initialValue: _category,
                isExpanded: true,

                decoration: const InputDecoration(
                  labelText: 'Category',
                ),

                // Creates the category dropdown options
                items: _categories.map((category) {

                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );

                }).toList(),

                // Updates the selected category
                onChanged: (value) {

                  if (value != null) {

                    setState(() {
                      _category = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 12),

              // Displays the selected date
              ListTile(
                leading: const Icon(
                  Icons.calendar_today,
                ),

                title: const Text('Expense Date'),

                // Formats the selected date
                subtitle: Text(
                  MaterialLocalizations.of(context)
                      .formatShortDate(_date),
                ),

                // Opens the date picker
                onTap: _selectDate,
              ),
            ],
          ),
        ),
      ),

      actions: [

        // Cancels the form
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),

        // Saves the expense
        ElevatedButton(
          onPressed: _saveExpense,
          child: const Text('Save Expense'),
        ),
      ],
    );
  }

  // Releases the text controllers
  @override
  void dispose() {

    _descriptionController.dispose();

    _amountController.dispose();

    super.dispose();
  }
}
