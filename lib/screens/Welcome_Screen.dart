
// Imports Flutter's Material design components
import 'package:material_ui/material_ui.dart';

// Imports the common TripMint theme
import '../theme/app_theme.dart';

// Creates the welcome screen
class WelcomeScreen extends StatelessWidget {

  // Constructor of the welcome screen
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Provides the main screen layout
    return Scaffold(

      // Keeps content away from the system status bar
      body: SafeArea(

        // Allows scrolling on smaller devices
        child: SingleChildScrollView(

          // Arranges screen elements vertically
          child: Column(
            children: [

              // Creates the top branding section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                color: AppTheme.primaryColor,

                child: const Column(
                  children: [

                    // Displays the travel icon
                    Icon(
                      Icons.travel_explore,
                      size: 100,
                      color: Colors.white,
                    ),

                    // Adds vertical spacing
                    SizedBox(height: 20),

                    // Displays the application name
                    Text(
                      'TripMint',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 10),

                    // Displays the application tagline
                    Text(
                      'Plan Smart. Spend Wisely. Explore More.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.accentColor,
                      ),
                    ),
                  ],
                ),
              ),

              // Creates the main content section
              Padding(
                padding: const EdgeInsets.all(24),

                child: Column(
                  children: [

                    // Displays the welcome heading
                    const Text(
                      'Your journey starts here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Explains the purpose of TripMint
                    const Text(
                      'Plan your adventures, manage your travel expenses and explore with confidence.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppTheme.textColor,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Displays the journey planning feature
                    const ListTile(
                      leading: Icon(
                        Icons.map_outlined,
                        color: AppTheme.secondaryColor,
                      ),
                      title: Text('Plan your journeys'),
                    ),

                    // Displays the budget management feature
                    const ListTile(
                      leading: Icon(
                        Icons.account_balance_wallet_outlined,
                        color: AppTheme.secondaryColor,
                      ),
                      title: Text('Manage your travel budget'),
                    ),

                    // Displays the offline access feature
                    const ListTile(
                      leading: Icon(
                        Icons.wifi_off,
                        color: AppTheme.secondaryColor,
                      ),
                      title: Text('Access your plans offline'),
                    ),

                    const SizedBox(height: 25),

                    // Creates the Get Started button
                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(

                        // Temporary action until registration is developed
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Registration coming soon'),
                            ),
                          );
                        },

                        // Defines the button colours
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                        ),

                        child: const Text('Get Started'),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Creates the sign-in button
                    TextButton(

                      // Temporary action until login is developed
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Sign in coming soon'),
                          ),
                        );
                      },

                      child: const Text(
                        'Already have an account? Sign In',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
