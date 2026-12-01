
// Imports Flutter Material components
import 'package:material_ui/material_ui.dart';

// Imports the journey data model
import '../models/journey.dart';

// Imports the application theme
import '../theme/app_theme.dart';

// Creates a reusable journey form
class JourneyForm extends StatefulWidget {

  // Stores an existing journey when editing
  final Journey? journey;

  // Creates the form constructor
  const JourneyForm({
    super.key,
    this.journey,
  });

  @override
  State<JourneyForm> createState() => _JourneyFormState();
}

// Manages the journey form state
class _JourneyFormState extends State<JourneyForm> {

  // Creates a key for form validation
  final _formKey = GlobalKey<FormState>();

  // Creates controllers for the input fields
  final _titleController = TextEditingController();
  final _destinationController = TextEditingController();
  final _budgetController = TextEditingController();
  final _descriptionController = TextEditingController();

  // Stores the selected travel dates
  DateTime? _startDate;
  DateTime? _endDate;

  // Loads existing journey information when editing
  @override
  void initState() {
    super.initState();

    // Gets the existing journey
    final journey = widget.journey;

    // Populates the form when editing a journey
    if (journey != null) {
      _titleController.text = journey.title;
      _destinationController.text = journey.destination;
      _budgetController.text = journey.budget.toString();
      _descriptionController.text = journey.description;
      _startDate = journey.startDate;
      _endDate = journey.endDate;
    }
  }

  // Allows the user to select a travel date
  Future<void> _selectDate(bool isStartDate) async {

    // Opens the date picker
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? _startDate ?? DateTime.now()
          : _endDate ?? _startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    // Checks whether a date was selected
    if (selectedDate == null || !mounted) return;

    // Updates the selected date
    setState(() {
      if (isStartDate) {
        _startDate = selectedDate;

        // Resets an invalid end date
        if (_endDate != null &&
            _endDate!.isBefore(selectedDate)) {
          _endDate = null;
        }
      } else {
        _endDate = selectedDate;
      }
    });
  }

  // Validates and returns the journey information
  void _saveJourney() {

    // Validates the input fields
    if (!_formKey.currentState!.validate()) return;

    // Checks whether both dates have been selected
    if (_startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select both travel dates.'),
        ),
      );
      return;
    }

    // Checks whether the end date is valid
    if (_endDate!.isBefore(_startDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'End date cannot be before the start date.',
          ),
        ),
      );
      return;
    }

    // Creates a journey using the entered information
    final journey = Journey(
      id: widget.journey?.id ?? '',
      title: _titleController.text.trim(),
      destination: _destinationController.text.trim(),
      startDate: _startDate!,
      endDate: _endDate!,
      budget: double.parse(_budgetController.text.trim()),
      description: _descriptionController.text.trim(),
      createdAt: widget.journey?.createdAt ?? DateTime.now(),
    );

    // Returns the journey to the parent screen
    Navigator.pop(context, journey);
  }

  // Formats the selected date for display
  String _formatDate(DateTime? date) {

    // Displays a placeholder when no date is selected
    if (date == null) return 'Select date';

    // Formats the date using Flutter localisation
    return MaterialLocalizations.of(context)
        .formatShortDate(date);
  }

  @override
  Widget build(BuildContext context) {

    // Checks whether the form is being used for editing
    final isEditing = widget.journey != null;

    // Creates the journey form layout
    return AlertDialog(

      // Displays the appropriate form title
      title: Text(
        isEditing ? 'Edit Journey' : 'New Journey',
      ),

      // Allows the form to scroll
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // Creates the journey title field
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Journey title',
                  border: OutlineInputBorder(),
                ),

                // Validates the journey title
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a journey title';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Creates the destination field
              TextFormField(
                controller: _destinationController,
                decoration: const InputDecoration(
                  labelText: 'Destination',
                  border: OutlineInputBorder(),
                ),

                // Validates the destination
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a destination';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Creates the start date selector
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.calendar_today_outlined,
                  color: AppTheme.secondaryColor,
                ),
                title: const Text('Start date'),
                subtitle: Text(_formatDate(_startDate)),
                onTap: () => _selectDate(true),
              ),

              // Creates the end date selector
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.calendar_today_outlined,
                  color: AppTheme.secondaryColor,
                ),
                title: const Text('End date'),
                subtitle: Text(_formatDate(_endDate)),
                onTap: () => _selectDate(false),
              ),

              const SizedBox(height: 16),

              // Creates the travel budget field
              TextFormField(
                controller: _budgetController,
                keyboardType:
                const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Planned budget',
                  prefixText: 'LKR ',
                  border: OutlineInputBorder(),
                ),

                // Validates the entered budget
                validator: (value) {

                  // Converts the input into a number
                  final budget = double.tryParse(
                    value?.trim() ?? '',
                  );

                  // Rejects invalid or negative budgets
                  if (budget == null ||
                      !budget.isFinite ||
                      budget <= 0) {
                    return 'Enter a valid budget above zero';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              // Creates the optional description field
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),

      // Creates the form action buttons
      actions: [

        // Closes the form without saving
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),

        // Validates and returns the journey
        ElevatedButton(
          onPressed: _saveJourney,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.primaryColor,
            foregroundColor: Colors.white,
          ),
          child: Text(
            isEditing ? 'Update' : 'Save Journey',
          ),
        ),
      ],
    );
  }

  // Releases the text controllers
  @override
  void dispose() {
    _titleController.dispose();
    _destinationController.dispose();
    _budgetController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }
}
