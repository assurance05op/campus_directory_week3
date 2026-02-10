import 'package:flutter/material.dart';
import 'departments_screen.dart';
import 'department_detail_screen.dart';
import 'faculty_screen.dart'; // Make sure to create this file

void main() {
  runApp(const CampusDirectoryApp());
}

class CampusDirectoryApp extends StatelessWidget {
  const CampusDirectoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VVU Campus Directory',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/departments': (context) => const DepartmentsScreen(),
        '/faculty': (context) => const FacultyScreen(), // Added faculty route
        '/department/detail': (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
          return DepartmentDetailScreen(
            departmentName: args?['name'] ?? 'Unknown Department',
          );
        },
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VVU Campus Directory'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to VVU Directory',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/departments');
              },
              child: const Text('View Departments'),
            ),
            const SizedBox(height: 15), // Added spacing
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/faculty'); // Added faculty navigation
              },
              child: const Text('Faculty Directory'),
            ),
          ],
        ),
      ),
    );
  }
}