import 'package:flutter/material.dart';

class FacultyScreen extends StatelessWidget {
  const FacultyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample faculty data
    final List<Map<String, String>> facultyMembers = [
      {
        'name': 'Dr. John Mensah',
        'department': 'Computer Science',
        'position': 'Head of Department'
      },
      {
        'name': 'Prof. Akua Owusu',
        'department': 'Business Administration',
        'position': 'Professor of Marketing'
      },
      {
        'name': 'Dr. Kwame Asante',
        'department': 'Electrical Engineering',
        'position': 'Senior Lecturer'
      },
      {
        'name': 'Dr. Ama Serwaa',
        'department': 'Computer Science',
        'position': 'Associate Professor'
      },
      {
        'name': 'Prof. Kofi Ansah',
        'department': 'Business Administration',
        'position': 'Dean, Faculty of Business'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Faculty Directory'),
      ),
      body: ListView.builder(
        itemCount: facultyMembers.length,
        itemBuilder: (context, index) {
          final faculty = facultyMembers[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue[100],
                child: Icon(
                  Icons.person,
                  color: Colors.blue[800],
                ),
              ),
              title: Text(
                faculty['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(faculty['department']!),
                  Text(
                    faculty['position']!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Show faculty details in a dialog
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(faculty['name']!),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Department: ${faculty['department']!}'),
                        Text('Position: ${faculty['position']!}'),
                        const SizedBox(height: 10),
                        const Text('Email: faculty@vvu.edu.gh'),
                        const Text('Office: Room 301, Main Building'),
                        const Text('Phone: +233 24 123 4567'),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                      TextButton(
                        onPressed: () {
                          // Could add contact functionality here
                          Navigator.pop(context);
                        },
                        child: const Text('Contact'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}