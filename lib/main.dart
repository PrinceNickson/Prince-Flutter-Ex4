import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const StepCounterApp());
}

class StepCounterApp extends StatelessWidget {
  const StepCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Step Counter',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Step Counter',
            style: TextStyle(fontSize: 22, letterSpacing: 4),
          ),
          backgroundColor: const Color.fromARGB(255, 175, 236, 208),
          centerTitle: true,
        ),
        body: ListView(
          children: const [
            StepItem(
              activityName: 'Morning Walk',
              imageUrl: 'assets/images/walk.jpg',
              stepsTaken: 4200,
              goalSteps: 10000,
              date: '2025-11-06',
            ),
            StepItem(
              activityName: 'Office Walk',
              imageUrl: 'assets/images/office_walk.jpg',
              stepsTaken: 2300,
              goalSteps: 8000,
              date: '2025-11-06',
            ),
            StepItem(
              activityName: 'Evening Jog',
              imageUrl: 'assets/images/jog.jpg',
              stepsTaken: 7100,
              goalSteps: 10000,
              date: '2025-11-06',
            ),
            StepItem(
              activityName: 'Park Walk',
              imageUrl: 'assets/images/park.jpg',
              stepsTaken: 6000,
              goalSteps: 9000,
              date: '2025-11-05',
            ),
            StepItem(
              activityName: 'Home Activity',
              imageUrl: 'assets/images/home_steps.jpg',
              stepsTaken: 3200,
              goalSteps: 7000,
              date: '2025-11-05',
            ),
          ],
        ),
      ),
    );
  }
}

class StepItem extends StatelessWidget {
  final String activityName, imageUrl, date;
  final int stepsTaken, goalSteps;

  const StepItem({
    super.key,
    required this.activityName,
    required this.imageUrl,
    required this.stepsTaken,
    required this.goalSteps,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd MMM yyyy');
    double progress = stepsTaken / goalSteps;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.grey, width: 0.5),
      ),
      elevation: 2,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            width: 130,
            height: 130,
            child: Image.asset(imageUrl, fit: BoxFit.cover),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activityName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  minHeight: 8,
                  backgroundColor: Colors.grey[300],
                  color: Colors.green,
                ),
                const SizedBox(height: 8),
                Text(
                  'Progress: ${(progress * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 5),
                Text(
                  'Steps: $stepsTaken / $goalSteps',
                  style: const TextStyle(fontSize: 15, color: Colors.black87),
                ),
                const SizedBox(height: 5),
                Text(
                  'Date: ${dateFormat.format(DateTime.parse(date))}',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('"$activityName" progress updated! 👣'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Update Steps'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
