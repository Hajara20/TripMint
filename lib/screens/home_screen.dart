
// Imports Flutter Material components
import 'package:material_ui/material_ui.dart';

// Imports Provider state management
import 'package:provider/provider.dart';

// Imports the journey provider
import '../providers/journey_provider.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Creates the home dashboard
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Retrieves journey data from the provider
    final journeyProvider = context.watch<JourneyProvider>();

    // Creates the dashboard layout
    return Scaffold(
      appBar: AppBar(
        title: const Text('TripMint'),
      ),

      // Allows the dashboard to scroll
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Displays the welcome heading
              const Text(
                'Ready to explore?',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),

              const SizedBox(height: 8),

              // Displays the dashboard introduction
              const Text(
                'Your next adventure starts here.',
                style: TextStyle(
                  fontSize: 15,
                  color: AppTheme.textColor,
                ),
              ),

              const SizedBox(height: 24),

              // Displays the total travel budget
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: AppTheme.accentColor,
                      size: 30,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Total Travel Budget',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Displays the calculated budget
                    Text(
                      'LKR ${journeyProvider.totalBudget.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Displays the number of journeys
                    Text(
                      '${journeyProvider.totalJourneys} planned journeys',
                      style: const TextStyle(
                        color: AppTheme.accentColor,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Displays the journey section heading
              const Text(
                'My Journeys',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),

              const SizedBox(height: 16),

              // Displays a loading indicator
              if (journeyProvider.isLoading)
                const Center(
                  child: CircularProgressIndicator(),
                )

              // Displays database errors
              else if (journeyProvider.errorMessage != null)
                Center(
                  child: Text(
                    journeyProvider.errorMessage!,
                    style: const TextStyle(
                      color: Colors.red,
                    ),
                  ),
                )

              // Displays an empty state when no journeys exist
              else if (journeyProvider.journeys.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [

                        Icon(
                          Icons.luggage_outlined,
                          size: 65,
                          color: AppTheme.secondaryColor,
                        ),

                        SizedBox(height: 16),

                        Text(
                          'No journeys yet',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          'Start planning your first adventure.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )

                // Displays existing journey records
                else
                  ...journeyProvider.journeys.map(
                        (journey) => Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.location_on_outlined,
                          color: AppTheme.secondaryColor,
                        ),
                        title: Text(journey.title),
                        subtitle: Text(journey.destination),
                        trailing: Text(
                          'LKR ${journey.budget.toStringAsFixed(0)}',
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
