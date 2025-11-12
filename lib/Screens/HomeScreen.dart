import 'package:flutter/material.dart';
import 'package:lab1_223266/Models/ExamModel.dart';
import 'package:lab1_223266/Widgets/ExamCard.dart';

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Exam> exams = [
    Exam(
        subject: "Web Programming",
        dateTime: DateTime.now().add(const Duration(days: 7, hours: 0)),
        rooms: ["Amphitheatre", "Lab 200AB"]),
    Exam(
        subject: "Web Design",
        dateTime: DateTime.now().subtract(const Duration(days: 1, hours: 17)),
        rooms: ["Lab 215"]),
    Exam(
        subject: "Advanced Programming",
        dateTime: DateTime.now().add(const Duration(days: 10, hours: 21)),
        rooms: ["117"]),
    Exam(
        subject: "Object Oriented Programming",
        dateTime: DateTime.now().subtract(const Duration(days: 3, hours: 5)),
        rooms: ["Lab 200AB", "Lab 200V"]),
    Exam(
        subject: "Economics",
        dateTime: DateTime.now().add(const Duration(days: 3, hours: 1)),
        rooms: ["Amphitheatre"]),
    Exam(
        subject: "Computer Graphics",
        dateTime: DateTime.now().subtract(const Duration(days: 0, hours: 3)),
        rooms: ["Lab 200AB"]),
    Exam(
        subject: "Discrete Mathematics",
        dateTime: DateTime.now().subtract(const Duration(days: 4, hours: 12)),
        rooms: ["Lab 117", "Lab 115"]),
    Exam(
        subject: "Calculus",
        dateTime: DateTime.now().add(const Duration(days: 14, hours: 1)),
        rooms: ["Lab 215", "Lab 200AB", "Lab 200V"]),
    Exam(
        subject: "Advanced Web Design",
        dateTime: DateTime.now().add(const Duration(days: 0, hours: 1)),
        rooms: ["200AB"]),
    Exam(
        subject: "Operating Systems",
        dateTime: DateTime.now().add(const Duration(days: 15, hours: 12)),
        rooms: ["Amphitheatre", "Lab 200AB"]),

  ];

  late List<Exam> sortedExams;

  @override
  void initState(){
    super.initState();
    sortedExams = List.from(exams);
    sortedExams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }


  @override
  Widget build(BuildContext context) {
    final int totalExams = sortedExams.length;
    return Scaffold(
      appBar: AppBar(title: const Text("Raspored za ispiti - 223266")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: totalExams,
                itemBuilder: (context, index){
                  return Examcard(exam: sortedExams[index]);
                },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            child: Center(
              child: Chip(
                  label: Text(
                    "Total Exams: $totalExams",
                    style: TextStyle(
                      color: Theme.of(context).primaryColorDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  backgroundColor: Colors.white,
                  avatar: Icon(
                    Icons.school,
                    color: Theme.of(context).primaryColor
                  ),
                  side: BorderSide(color: Theme.of(context).primaryColor),
              ),
            ),
          )
        ],
      )
    );
    return const Placeholder();
  }
}
