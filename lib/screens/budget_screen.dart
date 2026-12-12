
// Imports Flutter components
import 'package:material_ui/material_ui.dart';

// Imports Provider
import 'package:provider/provider.dart';

// Imports the journey model
import '../models/journey.dart';

// Imports existing providers
import '../providers/journey_provider.dart';
import '../providers/expense_provider.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Creates the budget screen
class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

// Manages the budget screen
class _BudgetScreenState extends State<BudgetScreen> {

  // Stores the selected journey ID
  String? _selectedJourneyId;

  // Opens the budget editing form
  Future<void> _editBudget(Journey journey) async {

    // Retrieves the journey provider
    final provider = context.read<JourneyProvider>();

    // Creates a controller with the current budget
    final controller = TextEditingController(
      text: journey.budget.toStringAsFixed(2),
    );

    // Creates a form validation key
    final formKey = GlobalKey<FormState>();

    // Opens the budget editing dialog
    final newBudget = await showDialog<double>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Budget'),

        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,

            // Allows decimal numbers
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),

            decoration: const InputDecoration(
              labelText: 'New Budget',
              prefixText: 'LKR ',
            ),

            // Validates the budget amount
            validator: (value) {
              final amount = double.tryParse(value?.trim() ?? '');

              if (amount == null ||
                  !amount.isFinite ||
                  amount <= 0) {
                return 'Enter a valid budget';
              }

              return null;
            },
          ),
        ),

        actions: [

          // Cancels the changes
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),

          // Validates and returns the new budget
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(
                  context,
                  double.parse(controller.text.trim()),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    // Releases the controller after the dialog closes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.dispose();
    });

    // Stops if the user cancels
    if (newBudget == null || !mounted) return;

    // Creates an updated journey with the new budget
    final updatedJourney = Journey(
      id: journey.id,
      title: journey.title,
      destination: journey.destination,
      startDate: journey.startDate,
      endDate: journey.endDate,
      budget: newBudget,
      description: journey.description,
      createdAt: journey.createdAt,
    );

    try {

      // Updates the journey in Firebase
      await provider.updateJourney(updatedJourney);

      if (!mounted) return;

      // Displays a confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Budget updated successfully.'),
        ),
      );

    } catch (e) {

      // Logs the database error
      debugPrint('Unable to update budget: $e');

      if (!mounted) return;

      // Displays an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to update budget.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    // Retrieves journey data
    final journeyProvider = context.watch<JourneyProvider>();

    // Retrieves expense data
    final expenseProvider = context.watch<ExpenseProvider>();

    // Finds the selected journey
    Journey? selectedJourney;

    for (final journey in journeyProvider.journeys) {
      if (journey.id == _selectedJourneyId) {
        selectedJourney = journey;
        break;
      }
    }

    // Stores the current journey
    final currentJourney = selectedJourney;

    return Scaffold(

      // Displays the screen title
      appBar: AppBar(
        title: const Text('Budget Management'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Displays the journey selection heading
            const Text(
              'Select Journey',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),

            const SizedBox(height: 12),

            // Displays available journeys
            DropdownButtonFormField<String>(
              key: ValueKey(currentJourney?.id),
              initialValue: currentJourney?.id,
              isExpanded: true,

              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              hint: const Text('Choose a journey'),

              // Creates the dropdown options
              items: journeyProvider.journeys.map((journey) {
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
                setState(() {
                  _selectedJourneyId = value;
                });

                if (value != null) {
                  expenseProvider.loadExpenses(value);
                }
              },
            ),

            const SizedBox(height: 24),

            // Displays a message when no journey is selected
            if (currentJourney == null)
              const Center(
                child: Text('Select a journey to view its budget.'),
              )

            // Displays a loading indicator
            else if (expenseProvider.isLoading)
              const Center(
                child: CircularProgressIndicator(),
              )

            // Displays database errors
            else if (expenseProvider.errorMessage != null)
                Center(
                  child: Text(expenseProvider.errorMessage!),
                )

              // Displays the budget information
              else
                _buildBudgetDetails(
                  currentJourney,
                  expenseProvider.totalExpenses,
                ),
          ],
        ),
      ),
    );
  }

  // Displays the budget calculations
  Widget _buildBudgetDetails(
      Journey journey,
      double totalExpenses,
      ) {

    // Retrieves the planned budget
    final budget = journey.budget;

    // Calculates the remaining budget
    final remainingBudget = budget - totalExpenses;

    // Calculates the percentage spent
    final percentage = budget > 0
        ? (totalExpenses / budget) * 100
        : 0.0;

    // Checks whether the budget has been exceeded
    final isOverBudget = totalExpenses > budget;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Displays the planned budget
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),

          decoration: BoxDecoration(
            color: AppTheme.primaryColor,
            borderRadius: BorderRadius.circular(16),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Planned Budget',
                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 8),

              Text(
                'LKR ${budget.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // Opens the budget editing form
              TextButton.icon(
                onPressed: () => _editBudget(journey),
                icon: const Icon(
                  Icons.edit,
                  color: AppTheme.accentColor,
                ),
                label: const Text(
                  'Edit Budget',
                  style: TextStyle(
                    color: AppTheme.accentColor,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Displays the total expenses
        _summaryCard(
          'Total Spent',
          totalExpenses,
          AppTheme.textColor,
        ),

        const SizedBox(height: 16),

        // Displays the remaining budget
        _summaryCard(
          'Remaining Budget',
          remainingBudget,
          isOverBudget ? Colors.red : AppTheme.secondaryColor,
        ),

        const SizedBox(height: 24),

        // Displays the budget usage heading
        const Text(
          'Budget Usage',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        // Displays the budget progress bar
        LinearProgressIndicator(

          // Keeps the progress value between zero and one
          value: (percentage / 100).clamp(0.0, 1.0).toDouble(),

          minHeight: 12,
          backgroundColor: Colors.grey.shade300,

          // Changes the colour when over budget
          color: isOverBudget
              ? Colors.red
              : AppTheme.secondaryColor,
        ),

        const SizedBox(height: 12),

        // Displays the percentage spent
        Text('${percentage.toStringAsFixed(1)}% spent'),

        const SizedBox(height: 12),

        // Displays the budget status
        Text(
          isOverBudget
              ? 'Warning: You have exceeded your budget.'
              : 'You are within your budget.',
          style: TextStyle(
            color: isOverBudget
                ? Colors.red
                : AppTheme.secondaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // Creates a reusable financial summary card
  Widget _summaryCard(
      String title,
      double amount,
      Color colour,
      ) {

    return Card(
      color: Colors.white,

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Displays the summary heading
            Text(title),

            const SizedBox(height: 8),

            // Displays the financial amount
            Text(
              'LKR ${amount.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colour,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
