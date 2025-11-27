import 'package:flutter/material.dart';
import 'timetable_screen.dart';

class DaysSelectionDialog extends StatelessWidget {
  const DaysSelectionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Days',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            _buildDayOption(context, '5 Days', 5),
            _buildDayOption(context, '6 Days', 6),
            _buildDayOption(context, '7 Days', 7),
          ],
        ),
      ),
    );
  }

  Widget _buildDayOption(BuildContext context, String text, int days) {
    return ListTile(
      leading: Icon(
        Icons.calendar_today,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: Text(text),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TimetableScreen(numberOfDays: days),
          ),
        );
      },
    );
  }
}
