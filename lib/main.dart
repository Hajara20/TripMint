
// Imports Flutter's Material design components
import 'package:material_ui/material_ui.dart';

// Imports the custom TripMint theme
import 'theme/app_theme.dart';

// Starting point of the application
void main() {

  // Starts the TripMint application
  runApp(const MyApp());
}

// Main application widget
class MyApp extends StatelessWidget {

  // Constructor of the main application
  const MyApp({super.key});

  // Builds the main application
  @override
  Widget build(BuildContext context) {

    // Creates the Material application
    return MaterialApp(

      // Sets the application name
      title: 'TripMint',

      // Removes the debug banner
      debugShowCheckedModeBanner: false,

      // Applies the custom TripMint theme
      theme: AppTheme.lightTheme,

      // Opens the home screen
      home: const MyHomePage(),
    );
  }
}

// Creates a home screen that can update its content
class MyHomePage extends StatefulWidget {

  // Constructor of the home screen
  const MyHomePage({super.key});

  // Creates the state of the home screen
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Manages the state of the home screen
class _MyHomePageState extends State<MyHomePage> {

  // Stores the current counter value
  int counter = 0;

  // Increases the counter value
  void incrementCounter() {

    // Updates the screen when the value changes
    setState(() {
      counter++;
    });
  }

  // Builds the home screen interface
  @override
  Widget build(BuildContext context) {

    // Provides the basic screen layout
    return Scaffold(

      // Displays the application header
      appBar: AppBar(
        title: const Text('TripMint'),
      ),

      // Places the content in the centre
      body: Center(

        // Arranges the content vertically
        child: Column(

          // Centres the content vertically
          mainAxisAlignment: MainAxisAlignment.center,

          // Contains the screen elements
          children: [

            // Displays the counter description
            const Text(
              'You have pushed the button this many times:',
            ),

            // Displays the current counter value
            Text(
              '$counter',

              // Sets the counter text appearance
              style: const TextStyle(
                fontSize: 30,
                color: AppTheme.textColor,
              ),
            ),
          ],
        ),
      ),

      // Creates a floating button
      floatingActionButton: FloatingActionButton(

        // Increases the counter when pressed
        onPressed: incrementCounter,

        // Sets the button background colour
        backgroundColor: AppTheme.primaryColor,

        // Sets the button icon colour
        foregroundColor: Colors.white,

        // Displays the plus icon
        child: const Icon(Icons.add),
      ),
    );
  }
}
