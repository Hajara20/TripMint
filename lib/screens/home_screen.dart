
// Imports Flutter Material components
import 'package:material_ui/material_ui.dart';

// Imports Provider state management
import 'package:provider/provider.dart';

// Imports the journey provider
import '../providers/journey_provider.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Imports the My Journeys screen
import 'journeys_screen.dart';

// Creates the home dashboard
class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Retrieves journey data from the provider
    final journeyProvider = context.watch<JourneyProvider>();

    // Creates the dashboard layout
    return Scaffold(

      // Displays the application name
      appBar: AppBar(
        title: const Text('TripMint'),
      ),

      // Allows the dashboard to scroll
      body: SingleChildScrollView(
        child: Padding(

          // Adds space around the dashboard content
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),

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

                // Sets the budget card appearance
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Displays the wallet icon
                    const Icon(
                      Icons.account_balance_wallet_outlined,
                      color: AppTheme.accentColor,
                      size: 30,
                    ),

                    const SizedBox(height: 16),

                    // Displays the budget heading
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

                    // Sets the empty state card appearance
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: const Column(
                      children: [

                        // Displays the luggage icon
                        Icon(
                          Icons.luggage_outlined,
                          size: 65,
                          color: AppTheme.secondaryColor,
                        ),

                        SizedBox(height: 16),

                        // Displays the empty state heading
                        Text(
                          'No journeys yet',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 8),

                        // Encourages the user to create a journey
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

                        // Displays the destination icon
                        leading: const Icon(
                          Icons.location_on_outlined,
                          color: AppTheme.secondaryColor,
                        ),

                        // Displays the journey title
                        title: Text(journey.title),

                        // Displays the journey destination
                        subtitle: Text(journey.destination),

                        // Displays the journey budget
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

      // Creates the My Journeys navigation button
      floatingActionButton: FloatingActionButton.extended(

        // Sets the button colours
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,

        // Opens the My Journeys screen
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChangeNotifierProvider.value(

                // Shares the existing journey provider
                value: journeyProvider,

                // Displays the My Journeys screen
                child: const JourneysScreen(),
              ),
            ),
          );
        },

        // Displays the button icon
        icon: const Icon(Icons.luggage_outlined),

        // Displays the button label
        label: const Text('My Journeys'),
      ),
    );
  }
}
