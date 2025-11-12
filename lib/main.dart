import 'package:flutter/material.dart';

import 'Models/ExamModel.dart';
import 'Screens/ExamDetails.dart';
import 'Screens/HomeScreen.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити - 223266',
      // 🌙 Dark Theme Implementation 🌙
      theme: ThemeData(
        brightness: Brightness.dark,

        primarySwatch: Colors.teal,

        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.teal,
          brightness: Brightness.dark,
          accentColor: Colors.cyanAccent,
        ),

        canvasColor: Colors.black,
        scaffoldBackgroundColor: Colors.black,

        // 4. **Card/Surface Style (Enhanced for Modern Dark Mode):**
        cardTheme: CardThemeData(
          elevation: 2.0,
          shadowColor: Colors.cyanAccent.withOpacity(0.3), // Glow effect
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.0), // Soft corners
            side: BorderSide(
              color: Colors.grey.withOpacity(0.1),
              width: 0.5,
            ),
          ),
          color: Colors.grey[850], // Lighter surface for contrast
        ),

        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFF1F1F1F),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        textTheme: Typography.whiteMountainView.copyWith(
          titleLarge: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
          bodyMedium: TextStyle(color: Colors.grey[300]),
        ),

        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => const MyHomePage(title: 'Распоред за испити - 223266'),
        "/details": (context){
          final exam = ModalRoute.of(context)?.settings.arguments;
          if (exam is Exam) {
            return ExamDetailsScreen(exam: exam);
          }
          return Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: const Text('Error: Exam data not found.')),
          );
        }
      },
    );

  }
}