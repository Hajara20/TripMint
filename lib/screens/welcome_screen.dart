
// Imports Flutter's Material design components
import 'package:material_ui/material_ui.dart';

// Imports Provider state management
import 'package:provider/provider.dart';

// Imports the common application theme
import '../theme/app_theme.dart';

// Imports the authentication service
import '../services/auth_service.dart';

// Imports the journey provider
import '../providers/journey_provider.dart';

// Imports the home screen
import 'home_screen.dart';

// Creates the welcome screen
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

// Manages the welcome screen state
class _WelcomeScreenState extends State<WelcomeScreen> {

  // Creates the authentication service
  final AuthService _authService = AuthService();

  // Tracks the loading status
  bool _isLoading = false;

  // Starts the application using anonymous authentication
  Future<void> _getStarted() async {

    // Displays the loading indicator
    setState(() {
      _isLoading = true;
    });

    try {

      // Creates or restores an anonymous session
      await _authService.signInAnonymously();

      // Confirms that an authenticated user exists
      if (_authService.currentUser == null) {
        throw StateError('Authentication unsuccessful.');
      }

      // Checks whether the screen is still active
      if (!mounted) return;

      // Opens the home screen after successful authentication
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(

            // Creates the journey provider
            create: (context) => JourneyProvider(),

            // Connects the provider to the home screen
            child: const HomeScreen(),
          ),
        ),
      );

    } catch (e) {

      // Logs the actual authentication error
      debugPrint('TripMint authentication error: $e');

      // Checks whether the screen is still active
      if (!mounted) return;

      // Displays a user-friendly error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to start TripMint. Please try again.',
          ),
        ),
      );

    } finally {

      // Stops the loading indicator
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    // Creates the welcome screen layout
    return Scaffold(
      body: SafeArea(

        // Allows scrolling on smaller devices
        child: SingleChildScrollView(
          child: Column(
            children: [

              // Creates the branding section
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

                    // Adds spacing below the icon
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

                    // Adds spacing below the application name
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

                        // Prevents repeated button presses
                        onPressed: _isLoading
                            ? null
                            : _getStarted,

                        // Sets the button colours
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                        ),

                        // Displays loading or button text
                        child: _isLoading
                            ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppTheme.primaryColor,
                          ),
                        )
                            : const Text('Get Started'),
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
