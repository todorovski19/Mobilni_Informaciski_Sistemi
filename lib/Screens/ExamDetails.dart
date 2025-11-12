import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lab1_223266/Models/ExamModel.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({super.key, required this.exam});

  String getCountdownString(Duration difference) {
    if (difference.isNegative) {
      final int daysAgo = difference.inDays.abs();
      return "The exam was finished $daysAgo days ago.";
    }

    final int days = difference.inDays;
    final int hours = difference.inHours % 24;

    String daysText = days == 1 ? "day" : "days";
    String hoursText = hours == 1 ? "hour" : "hours";

    return "$days $daysText, $hours $hoursText left";
  }

  @override
  Widget build(BuildContext context) {
    final Duration timeRemaining = exam.dateTime.difference(DateTime.now());
    final String countdown = getCountdownString(timeRemaining);
    final bool isPast = timeRemaining.isNegative;
    return Scaffold(
      appBar: AppBar(title: Text(exam.subject)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subject,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 24),
            _buildDetailRow(
              context,
              icon: Icons.calendar_today,
              label: "Date: ",
              value: DateFormat('EEEE, dd.MM.yyyy').format(exam.dateTime),
            ),
            _buildDetailRow(
              context,
              icon: Icons.access_time_filled,
              label: "Time",
              value: "${DateFormat('HH:mm').format(exam.dateTime)} hour.",
            ),
            _buildDetailRow(
              context,
              icon: Icons.location_on,
              label: "Rooms:",
              value: exam.rooms.join(', '),
            ),
            const Divider(height: 40, thickness: 1),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isPast ? Colors.red[50] : Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isPast ? Colors.red[200]! : Colors.green[200]!,
                ),
              ),
              child: Center(
                child: Text(
                  countdown,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: isPast ? Colors.red[900] : Colors.green[900],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
      BuildContext context, {
        required IconData icon,
        required String label,
        required String value,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).primaryColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontSize: 17),
                children: [
                  TextSpan(
                    text: "$label ",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
