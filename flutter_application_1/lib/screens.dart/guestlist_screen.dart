// ignore_for_file: deprecated_member_use, unnecessary_import

import 'dart:ui';
import 'package:flutter/material.dart';

class GuestListScreen extends StatefulWidget {
  const GuestListScreen({super.key});

  @override
  State<GuestListScreen> createState() => _GuestListScreenState();
}

class _GuestListScreenState extends State<GuestListScreen> {
  final List<Map<String, dynamic>> _guests = [
    {"name": "Arjun", "isComing": false},
    {"name": "Divya", "isComing": true},
    {"name": "Ravi", "isComing": false},
  ];

  final TextEditingController _guestController = TextEditingController();

  void _addGuest() {
    if (_guestController.text.trim().isNotEmpty) {
      setState(() {
        _guests.add({"name": _guestController.text.trim(), "isComing": false});
        _guestController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text("Guest List 👥"),
        backgroundColor: Colors.pinkAccent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _guestController,
                    decoration: InputDecoration(
                      hintText: "Enter guest name",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  onPressed: _addGuest,
                  child: const Text("Add"),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _guests.length,
              itemBuilder: (context, index) {
                final guest = _guests[index];
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pinkAccent.withOpacity(0.3), Colors.white.withOpacity(0.2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CheckboxListTile(
                    title: Text(guest["name"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                    value: guest["isComing"],
                    onChanged: (val) {
                      setState(() {
                        guest["isComing"] = val!;
                      });
                    },
                    activeColor: Colors.pink,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
