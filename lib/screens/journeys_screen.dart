
// Imports Flutter Material components
import 'package:material_ui/material_ui.dart';

// Imports Provider state management
import 'package:provider/provider.dart';

// Imports the journey model
import '../models/journey.dart';

// Imports the journey provider
import '../providers/journey_provider.dart';

// Imports the reusable widgets
import '../widgets/journey_card.dart';
import '../widgets/journey_form.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Creates the My Journeys screen
class JourneysScreen extends StatefulWidget {
  const JourneysScreen({super.key});

  @override
  State<JourneysScreen> createState() => _JourneysScreenState();
}

// Manages the journey screen state
class _JourneysScreenState extends State<JourneysScreen> {

  // Stores the search text
  String _searchQuery = '';

  // Creates a controller for the search field
  final _searchController = TextEditingController();

  // Opens the form to create or edit a journey
  Future<void> _openJourneyForm(
      BuildContext context, {
        Journey? journey,
      }) async {

    // Gets the existing journey provider
    final provider = context.read<JourneyProvider>();

    // Opens the reusable journey form
    final result = await showDialog<Journey>(
      context: context,
      builder: (context) => JourneyForm(journey: journey),
    );

    // Stops if the user cancels the form
    if (result == null || !context.mounted) return;

    try {

      // Creates a new journey
      if (journey == null) {
        await provider.addJourney(result);
      } else {

        // Updates an existing journey
        await provider.updateJourney(result);
      }

      // Checks whether the screen is still active
      if (!context.mounted) return;

      // Displays a confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            journey == null
                ? 'Journey created successfully.'
                : 'Journey updated successfully.',
          ),
        ),
      );

    } catch (e) {

      // Logs the database error
      debugPrint('Unable to save journey: $e');

      // Checks whether the screen is still active
      if (!context.mounted) return;

      // Displays an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to save journey.'),
        ),
      );
    }
  }

  // Confirms and deletes a journey
  Future<void> _deleteJourney(
      BuildContext context,
      Journey journey,
      ) async {

    // Gets the existing journey provider
    final provider = context.read<JourneyProvider>();

    // Requests confirmation before deleting
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(

        // Displays the confirmation heading
        title: const Text('Delete Journey'),

        // Displays the selected journey title
        content: Text(
          'Are you sure you want to delete ${journey.title}?',
        ),

        actions: [

          // Cancels the deletion
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),

          // Confirms the deletion
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    // Stops if deletion is cancelled
    if (confirmed != true || !context.mounted) return;

    try {

      // Deletes the selected journey
      await provider.deleteJourney(journey.id);

      // Checks whether the screen is still active
      if (!context.mounted) return;

      // Displays a confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Journey deleted successfully.'),
        ),
      );

    } catch (e) {

      // Logs the database error
      debugPrint('Unable to delete journey: $e');

      // Checks whether the screen is still active
      if (!context.mounted) return;

      // Displays an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to delete journey.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    // Listens for journey data changes
    final provider = context.watch<JourneyProvider>();

    // Creates the screen layout
    return Scaffold(

      // Displays the screen title
      appBar: AppBar(
        title: const Text('My Journeys'),
      ),

      // Adds spacing around the screen content
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Displays the section heading
            const Text(
              'Your adventures',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),

            const SizedBox(height: 6),

            // Displays the section description
            const Text(
              'Plan and manage your upcoming trips.',
              style: TextStyle(
                color: AppTheme.textColor,
              ),
            ),

            const SizedBox(height: 20),

            // Creates the journey search field
            TextField(

              // Connects the search controller
              controller: _searchController,

              // Updates the search query when typing
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.trim().toLowerCase();
                });
              },

              // Sets the search field appearance
              decoration: InputDecoration(
                hintText: 'Search journeys or destinations',

                // Displays the search icon
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppTheme.secondaryColor,
                ),

                // Displays a clear button when text exists
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),

                  // Clears the search field
                  onPressed: () {
                    _searchController.clear();

                    // Restores the complete journey list
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                )
                    : null,

                // Sets the search field background
                filled: true,
                fillColor: Colors.white,

                // Creates rounded search field borders
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Displays the journey content
            Expanded(
              child: _buildJourneyList(context, provider),
            ),
          ],
        ),
      ),

      // Creates the new journey button
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,

        // Opens the journey creation form
        onPressed: () => _openJourneyForm(context),

        // Displays the button icon
        icon: const Icon(Icons.add),

        // Displays the button label
        label: const Text('New Journey'),
      ),
    );
  }

  // Displays journeys based on the provider state
  Widget _buildJourneyList(
      BuildContext context,
      JourneyProvider provider,
      ) {

    // Displays the loading indicator
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Displays a database error
    if (provider.errorMessage != null &&
        provider.journeys.isEmpty) {

      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Displays the database error message
            Text(provider.errorMessage!),

            // Allows the user to retry loading
            TextButton(
              onPressed: provider.loadJourneys,
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    }

    // Displays an empty state when no journeys exist
    if (provider.journeys.isEmpty) {

      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Displays the luggage icon
            Icon(
              Icons.luggage_outlined,
              size: 70,
              color: AppTheme.secondaryColor,
            ),

            SizedBox(height: 16),

            // Displays the empty state heading
            Text(
              'No journeys yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            // Encourages the user to create a journey
            Text(
              'Create your first journey to get started.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    // Filters journeys by title or destination
    final filteredJourneys = provider.journeys.where((journey) {

      // Checks whether the journey matches the search
      return journey.title.toLowerCase().contains(_searchQuery) ||
          journey.destination.toLowerCase().contains(_searchQuery);

    }).toList();

    // Displays an empty state when no search results exist
    if (filteredJourneys.isEmpty) {

      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Displays the search icon
            Icon(
              Icons.search_off,
              size: 60,
              color: AppTheme.secondaryColor,
            ),

            SizedBox(height: 16),

            // Displays the search result heading
            Text(
              'No matching journeys',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            // Encourages the user to try another search
            Text(
              'Try another journey title or destination.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    // Displays the matching journeys
    return ListView.builder(

      // Adds space below the final journey card
      padding: const EdgeInsets.only(bottom: 80),

      // Gets the number of matching journeys
      itemCount: filteredJourneys.length,

      itemBuilder: (context, index) {

        // Gets the matching journey
        final journey = filteredJourneys[index];

        // Displays the reusable journey card
        return JourneyCard(
          journey: journey,

          // Opens the form for editing
          onEdit: () => _openJourneyForm(
            context,
            journey: journey,
          ),

          // Opens the deletion confirmation
          onDelete: () => _deleteJourney(context, journey),
        );
      },
    );
  }

  // Releases resources when the screen is closed
  @override
  void dispose() {

    // Disposes the search controller
    _searchController.dispose();

    // Disposes the screen state
    super.dispose();
  }
}
