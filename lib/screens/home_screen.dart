
// Imports Flutter's Material design components
import 'package:material_ui/material_ui.dart';

// Creates the home screen
class HomeScreen extends StatelessWidget {

  // Constructor of the home screen
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // Creates the dashboard layout
    return Scaffold(

      // Displays the application header
      appBar: AppBar(
        title: const Text('TripMint'),
      ),

      // Displays temporary dashboard content
      body: const Center(
        child: Text(
          'Welcome to TripMint',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
