import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lab1_223266/Models/ExamModel.dart';

class Examcard extends StatelessWidget {
  final Exam exam;
  const Examcard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final bool isPastExam = exam.dateTime.isBefore(DateTime.now());

    final String dateExam = DateFormat('dd.MM.yyyy').format(exam.dateTime);
    final String timeExam = DateFormat('HH:mm').format(exam.dateTime);
    final String rooms = exam.rooms.join(', ');

    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final Color primaryAccent = colorScheme.secondary;
    final Color surfaceColor = Theme.of(context).cardColor;
    final Color textColor = Theme.of(context).textTheme.bodyMedium?.color ?? Colors.white;
    final Color dimmedTextColor = textColor.withOpacity(0.6);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),

      color: surfaceColor,

      child: InkWell(
        borderRadius: BorderRadius.circular(14.0),
        onTap: (){
          Navigator.pushNamed(
              context,
              '/details',
              arguments: exam);
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: isPastExam ? dimmedTextColor : primaryAccent,
                  decoration: isPastExam ? TextDecoration.lineThrough : TextDecoration.none,
                  decorationColor: dimmedTextColor,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 12),
              _buildInfoRow(
                context,
                icon: Icons.calendar_today_outlined,
                text: dateExam,
                isPastExam: isPastExam,
                textColor: dimmedTextColor,
              ),
              const SizedBox(height: 8),
              _buildInfoRow(
                context,
                icon: Icons.access_time,
                text: timeExam,
                isPastExam: isPastExam,
                textColor: dimmedTextColor,
              ),
              const SizedBox(height: 8),
              _buildInfoRow(
                context,
                icon: Icons.location_on_outlined,
                text: rooms,
                isPastExam: isPastExam,
                textColor: dimmedTextColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      BuildContext context, {
        required IconData icon,
        required String text,
        required bool isPastExam,
        required Color textColor,
      }) {
    final Color itemColor = isPastExam ? textColor : textColor;

    return Row(
      children: [
        Icon(icon, size: 18, color: itemColor,),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 15, color: itemColor),
          ),
        ),
      ],
    );
  }
}