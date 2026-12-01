
// Imports Flutter's Material design components
import 'package:material_ui/material_ui.dart';
// Stores the common colours and styles used in TripMint
class AppTheme {

  // Dark green used for main buttons and headings
  static const Color primaryColor = Color(0xFF123D36);

  // Mint green used for secondary elements
  static const Color secondaryColor = Color(0xFF248C78);

  // Golden colour used for highlights
  static const Color accentColor = Color(0xFFE9B872);

  // Light background colour used across the application
  static const Color backgroundColor = Color(0xFFF7F8F4);

  // Dark colour used for readable text
  static const Color textColor = Color(0xFF202B33);

  // Defines the common theme for the application
  static final ThemeData lightTheme = ThemeData(

    // Enables Material 3 design
    useMaterial3: true,

    // Sets the main application colour
    primaryColor: primaryColor,

    // Sets the background colour of screens
    scaffoldBackgroundColor: backgroundColor,

    // Defines the application colour scheme
    colorScheme: ColorScheme.fromSeed(

      // Base colour used to generate the colour scheme
      seedColor: primaryColor,

      // Sets the primary colour
      primary: primaryColor,

      // Sets the secondary colour
      secondary: secondaryColor,

      // Sets the highlight colour
      tertiary: accentColor,
    ),

    // Defines the appearance of the application header
    appBarTheme: const AppBarTheme(

      // Sets the header background colour
      backgroundColor: primaryColor,

      // Sets the header text and icon colour
      foregroundColor: Colors.white,

      // Places the title in the centre
      centerTitle: true,

      // Removes the shadow below the header
      elevation: 0,
    ),
  );
}
