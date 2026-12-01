
// Imports Flutter Material components
import 'package:material_ui/material_ui.dart';

// Imports the journey data model
import '../models/journey.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Creates a reusable journey card
class JourneyCard extends StatelessWidget {

  // Stores the journey to be displayed
  final Journey journey;

  // Handles the edit action
  final VoidCallback onEdit;

  // Handles the delete action
  final VoidCallback onDelete;

  // Creates the journey card constructor
  const JourneyCard({
    super.key,
    required this.journey,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {

    // Formats the start date
    final startDate = MaterialLocalizations.of(context)
        .formatShortDate(journey.startDate);

    // Formats the end date
    final endDate = MaterialLocalizations.of(context)
        .formatShortDate(journey.endDate);

    // Creates the card layout
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Displays the journey title and destination
            Row(
              children: [

                // Creates the destination icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F0E9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.location_on_outlined,
                    color: AppTheme.secondaryColor,
                    size: 28,
                  ),
                ),

                const SizedBox(width: 12),

                // Displays the journey information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Displays the journey title
                      Text(
                        journey.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),

                      const SizedBox(height: 4),

                      // Displays the destination
                      Text(
                        journey.destination,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.textColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // Creates the edit and delete menu
                PopupMenuButton<String>(

                  // Handles the selected menu option
                  onSelected: (value) {
                    if (value == 'edit') {
                      onEdit();
                    } else if (value == 'delete') {
                      onDelete();
                    }
                  },

                  // Displays the available actions
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'edit',
                      child: Text('Edit journey'),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete journey'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            const Divider(),

            const SizedBox(height: 8),

            // Displays the travel dates
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 18,
                  color: AppTheme.secondaryColor,
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text('$startDate - $endDate'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Displays the budget label
            const Text(
              'Planned budget',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 4),

            // Displays the journey budget
            Text(
              'LKR ${journey.budget.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),

            // Displays the description only when available
            if (journey.description.isNotEmpty) ...[
              const SizedBox(height: 12),

              Text(
                journey.description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.textColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
