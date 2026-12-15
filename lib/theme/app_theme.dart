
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

  // Light grey colour used for borders
  static const Color borderColor = Color(0xFFDDE5E0);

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
      seedColor: primaryColor,
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: accentColor,
      surface: Colors.white,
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

      // Maintains the header colour while scrolling
      scrolledUnderElevation: 0,

      // Defines the header title style
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // Defines the appearance of elevated buttons
    elevatedButtonTheme: ElevatedButtonThemeData(

      style: ElevatedButton.styleFrom(

        // Sets the button colours
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,

        // Removes unnecessary shadows
        elevation: 0,

        // Sets a comfortable button height
        minimumSize: const Size(0, 48),

        // Sets the internal button spacing
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 14,
        ),

        // Creates rounded button corners
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        // Defines the button text style
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Defines the appearance of text buttons
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: secondaryColor,
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Defines the appearance of application cards
    cardTheme: CardThemeData(

      // Sets the card background colour
      color: Colors.white,

      // Removes heavy shadows
      elevation: 0,

      // Defines rounded corners and a subtle border
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(
          color: borderColor,
        ),
      ),
    ),

    // Defines the appearance of input fields
    inputDecorationTheme: InputDecorationTheme(

      // Enables a white input background
      filled: true,
      fillColor: Colors.white,

      // Sets the internal field spacing
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      // Defines the input label colour
      labelStyle: const TextStyle(
        color: textColor,
      ),

      // Defines the placeholder colour
      hintStyle: const TextStyle(
        color: Colors.black54,
        fontSize: 14,
      ),

      // Defines the default input border
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      // Defines the border when the field is inactive
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: borderColor,
        ),
      ),

      // Highlights the selected input field
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: secondaryColor,
          width: 2,
        ),
      ),

      // Displays a red border for invalid input
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Colors.red,
        ),
      ),

      // Displays the selected invalid input field
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 2,
        ),
      ),
    ),

    // Defines the appearance of floating action buttons
    floatingActionButtonTheme: FloatingActionButtonThemeData(

      backgroundColor: primaryColor,
      foregroundColor: Colors.white,

      // Reduces the button shadow
      elevation: 2,

      // Creates rounded button corners
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),

    // Defines the appearance of dialog boxes
    dialogTheme: DialogThemeData(

      // Sets the dialog background colour
      backgroundColor: Colors.white,

      // Creates rounded dialog corners
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      // Defines the dialog heading style
      titleTextStyle: const TextStyle(
        color: primaryColor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),

      // Defines the dialog content style
      contentTextStyle: const TextStyle(
        color: textColor,
        fontSize: 14,
      ),
    ),

    // Defines the appearance of progress indicators
    progressIndicatorTheme: ProgressIndicatorThemeData(

      // Sets the progress colour
      color: secondaryColor,

      // Sets the progress track colour
      linearTrackColor: borderColor,

      // Creates rounded progress indicators
      borderRadius: BorderRadius.circular(10),
    ),

    // Defines the appearance of notification messages
    snackBarTheme: SnackBarThemeData(

      // Sets the notification background colour
      backgroundColor: primaryColor,

      // Displays readable white text
      contentTextStyle: const TextStyle(
        color: Colors.white,
      ),

      // Displays notifications above the screen edge
      behavior: SnackBarBehavior.floating,

      // Creates rounded notification corners
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),

    // Defines the appearance of divider lines
    dividerTheme: const DividerThemeData(
      color: borderColor,
      thickness: 1,
    ),
  );
}
