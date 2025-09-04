// ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors, deprecated_member_use

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/models.dart/task_model.dart';
import 'package:flutter_application_1/screens.dart/venue_screen.dart';

class ChecklistScreen extends StatefulWidget {
  @override
  _ChecklistScreenState createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  List<Task> tasks = [
    Task(title: 'Book Venue'),
    Task(title: 'Hire Photographer'),
    Task(title: 'Send Invitations'),
    Task(title: 'Order Cake'),
    Task(title: 'Choose Outfits'),
    Task(title: 'Arrange Transportation'),
    Task(title: 'Decorate Venue'),
    Task(title: 'Plan Ceremony'),
    Task(title: 'Confirm Guest List'),
    Task(title: 'Schedule Makeup Artist'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // light neutral background
      appBar: AppBar(
        title: const Text('Wedding Checklist'),
        backgroundColor: Colors.pinkAccent, // Keep AppBar pink
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.tealAccent.withOpacity(0.4),
                          Colors.blueAccent.withOpacity(0.2),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                        child: CheckboxListTile(
                          title: Text(
                            tasks[index].title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          value: tasks[index].isDone,
                          onChanged: (val) {
                            setState(() {
                              tasks[index].isDone = val!;
                            });
                          },
                          activeColor: Colors.teal, // tick color
                          checkColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.deepPurple, // Changed button color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => VenueScreen()),
                  );
                },
                child: const Text(
                  'View Venues',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
