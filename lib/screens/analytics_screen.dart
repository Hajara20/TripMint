
// Imports Flutter Material components
import 'package:material_ui/material_ui.dart';

// Imports Provider state management
import 'package:provider/provider.dart';

// Imports the existing providers
import '../providers/journey_provider.dart';
import '../providers/expense_provider.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Creates the Expense Analytics screen
class AnalyticsScreen extends StatefulWidget {

  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

// Manages the analytics screen
class _AnalyticsScreenState extends State<AnalyticsScreen> {

  // Stores the selected journey ID
  String? _selectedJourneyId;

  // Stores the available expense categories
  final List<String> _categories = [
    'Food',
    'Transport',
    'Accommodation',
    'Shopping',
    'Activities',
    'Other',
  ];

  // Calculates the total amount spent in each category
  double _calculateCategoryTotal(
      ExpenseProvider provider,
      String category,
      ) {

    // Stores the category total
    double total = 0;

    // Goes through the expense records
    for (final expense in provider.expenses) {

      // Checks whether the expense belongs to the category
      if (expense.category == category) {

        // Adds the expense amount to the total
        total += expense.amount;
      }
    }

    // Returns the calculated amount
    return total;
  }

  // Identifies the highest spending category
  String _highestCategory(ExpenseProvider provider) {

    // Stores the highest spending category
    String highestCategory = '';

    // Stores the highest spending amount
    double highestAmount = 0;

    // Goes through each expense category
    for (final category in _categories) {

      // Calculates the category total
      final amount = _calculateCategoryTotal(
        provider,
        category,
      );

      // Checks whether this category has a higher amount
      if (amount > highestAmount) {

        // Updates the highest amount
        highestAmount = amount;

        // Updates the highest spending category
        highestCategory = category;
      }
    }

    // Returns the highest spending category
    return highestCategory;
  }

  @override
  Widget build(BuildContext context) {

    // Retrieves the journey provider
    final journeyProvider = context.watch<JourneyProvider>();

    // Retrieves the expense provider
    final expenseProvider = context.watch<ExpenseProvider>();

    // Checks whether the selected journey still exists
    final hasSelection = journeyProvider.journeys.any(
          (journey) => journey.id == _selectedJourneyId,
    );

    return Scaffold(

      // Displays the screen title
      appBar: AppBar(
        title: const Text('Expense Analytics'),
      ),

      // Allows the screen to scroll
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Displays the screen heading
            const Text(
              'Understand your spending',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            // Displays the screen description
            const Text(
              'Discover where your travel money goes.',
              style: TextStyle(
                color: AppTheme.textColor,
              ),
            ),

            const SizedBox(height: 24),

            // Displays the journey selection heading
            const Text(
              'Select Journey',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Displays the available journeys
            DropdownButtonFormField<String>(
              key: ValueKey(
                hasSelection ? _selectedJourneyId : null,
              ),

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

              // Creates an option for each journey
              items: journeyProvider.journeys.map((journey) {

                return DropdownMenuItem<String>(
                  value: journey.id,
                  child: Text(
                    journey.title,
                    overflow: TextOverflow.ellipsis,
                  ),
                );

              }).toList(),

              // Loads expenses when a journey is selected
              onChanged: (value) {

                // Updates the selected journey
                setState(() {
                  _selectedJourneyId = value;
                });

                // Loads the selected journey expenses
                if (value != null) {
                  expenseProvider.loadExpenses(value);
                }
              },
            ),

            const SizedBox(height: 24),

            // Displays a loading indicator for journeys
            if (journeyProvider.isLoading)
              const Center(
                child: CircularProgressIndicator(),
              )

            // Displays journey loading errors
            else if (journeyProvider.errorMessage != null)
              Center(
                child: Text(journeyProvider.errorMessage!),
              )

            // Displays a message when no journey is selected
            else if (!hasSelection)
                const Center(
                  child: Text(
                    'Select a journey to view expense analytics.',
                    textAlign: TextAlign.center,
                  ),
                )

              // Displays a loading indicator for expenses
              else if (expenseProvider.isLoading)
                  const Center(
                    child: CircularProgressIndicator(),
                  )

                // Displays expense loading errors
                else if (expenseProvider.errorMessage != null)
                    Center(
                      child: Column(
                        children: [

                          Text(expenseProvider.errorMessage!),

                          // Allows the user to retry loading expenses
                          TextButton(
                            onPressed: () {
                              expenseProvider.loadExpenses(
                                _selectedJourneyId!,
                              );
                            },
                            child: const Text('Try Again'),
                          ),
                        ],
                      ),
                    )

                  // Displays an empty state
                  else if (expenseProvider.expenses.isEmpty)
                      const Center(
                        child: Column(
                          children: [

                            Icon(
                              Icons.bar_chart,
                              size: 70,
                              color: AppTheme.secondaryColor,
                            ),

                            SizedBox(height: 16),

                            Text(
                              'No expenses recorded yet',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 8),

                            Text(
                              'Add travel expenses to view your spending breakdown.',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )

                    // Displays the expense analytics
                    else
                      _buildAnalytics(expenseProvider),
          ],
        ),
      ),
    );
  }

  // Creates the expense analytics content
  Widget _buildAnalytics(ExpenseProvider provider) {

    // Retrieves the total expenses
    final totalExpenses = provider.totalExpenses;

    // Retrieves the highest spending category
    final highestCategory = _highestCategory(provider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Displays the total expenses card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),

          // Sets the card appearance
          decoration: BoxDecoration(
            color: AppTheme.primaryColor,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Displays the analytics icon
              const Icon(
                Icons.bar_chart,
                color: AppTheme.accentColor,
                size: 32,
              ),

              const SizedBox(height: 16),

              // Displays the total expenses heading
              const Text(
                'Total Expenses',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 8),

              // Displays the total expense amount
              Text(
                'LKR ${totalExpenses.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 12),

              // Displays the number of expenses
              Text(
                '${provider.expenses.length} recorded expenses',
                style: const TextStyle(
                  color: AppTheme.accentColor,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Displays the spending breakdown heading
        const Text(
          'Spending Breakdown',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),

        const SizedBox(height: 16),

        // Creates a card for each expense category
        for (final category in _categories)
          _buildCategoryCard(
            category,
            _calculateCategoryTotal(provider, category),
            totalExpenses,
          ),

        const SizedBox(height: 16),

        // Displays the spending insight
        if (highestCategory.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: const Color(0xFFE3F0E9),
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Displays the insight heading
                const Row(
                  children: [

                    Icon(
                      Icons.lightbulb_outline,
                      color: AppTheme.primaryColor,
                    ),

                    SizedBox(width: 8),

                    Text(
                      'Spending Insight',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Displays the highest spending category
                Text(
                  '$highestCategory is your highest spending category.',
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppTheme.textColor,
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(height: 20),
      ],
    );
  }

  // Creates a reusable category card
  Widget _buildCategoryCard(
      String category,
      double amount,
      double totalExpenses,
      ) {

    // Calculates the category spending percentage
    final percentage = totalExpenses > 0
        ? (amount / totalExpenses) * 100
        : 0.0;

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Displays the category name and percentage
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                // Displays the category name
                Text(
                  category,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),

                // Displays the calculated percentage
                Text(
                  '${percentage.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Displays the category progress bar
            LinearProgressIndicator(

              // Converts the percentage into a progress value
              value: (percentage / 100)
                  .clamp(0.0, 1.0)
                  .toDouble(),

              minHeight: 10,
              color: AppTheme.secondaryColor,
              backgroundColor: Colors.grey.shade300,
            ),

            const SizedBox(height: 10),

            // Displays the amount spent in this category
            Text(
              'LKR ${amount.toStringAsFixed(2)}',
              style: const TextStyle(
                color: AppTheme.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
