
// Imports Flutter's Material design components
import 'package:material_ui/material_ui.dart';
// Imports Firebase Core
import 'package:firebase_core/firebase_core.dart';

// Imports the generated Firebase configuration
import 'firebase_options.dart';

// Imports the common application theme
import 'theme/app_theme.dart';

// Imports the welcome screen
import 'screens/welcome_screen.dart';

// Starting point of the application
Future<void> main() async {

  // Prepares Flutter before initialising Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Initialises Firebase using the generated configuration
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Starts the TripMint application
  runApp(const MyApp());
}

// Main application widget
class MyApp extends StatelessWidget {

  // Constructor of the main application
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // Configures the TripMint application
    return MaterialApp(

      // Sets the application name
      title: 'TripMint',

      // Removes the debug banner
      debugShowCheckedModeBanner: false,

      // Applies the common application theme
      theme: AppTheme.lightTheme,

      // Displays the welcome screen
      home: const WelcomeScreen(),
    );
  }
}
