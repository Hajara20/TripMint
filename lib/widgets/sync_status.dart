
// Imports Flutter Material components
import 'package:material_ui/material_ui.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Creates a reusable synchronisation status widget
class SyncStatus extends StatelessWidget {

  // Checks whether the data comes from the local cache
  final bool isFromCache;

  // Checks whether changes are waiting to be synchronised
  final bool hasPendingWrites;

  // Receives the synchronisation status
  const SyncStatus({
    super.key,
    required this.isFromCache,
    required this.hasPendingWrites,
  });

  @override
  Widget build(BuildContext context) {

    // Stores the status message
    String message;

    // Stores the status icon
    IconData statusIcon;

    // Stores the status colour
    Color statusColor;

    // Checks whether changes are waiting to synchronise
    if (hasPendingWrites) {

      message = 'Pending Synchronisation';
      statusIcon = Icons.cloud_upload_outlined;
      statusColor = Colors.orange.shade800;

    }

    // Checks whether the data comes from the local cache
    else if (isFromCache) {

      message = 'Showing Cached Data';
      statusIcon = Icons.cloud_off;
      statusColor = Colors.grey.shade700;

    }

    // Displays the synchronised status
    else {

      message = 'Synced';
      statusIcon = Icons.cloud_done_outlined;
      statusColor = AppTheme.secondaryColor;

    }

    // Creates the status indicator
    return Container(

      width: double.infinity,

      padding: const EdgeInsets.all(12),

      // Sets the indicator appearance
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [

          // Displays the synchronisation icon
          Icon(
            statusIcon,
            color: statusColor,
            size: 22,
          ),

          const SizedBox(width: 10),

          // Displays the synchronisation message
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: statusColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
