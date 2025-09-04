// ignore_for_file: deprecated_member_use, unnecessary_import

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/guestlist_screen.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final List<Map<String, dynamic>> _budgetItems = [
    {"category": "Venue", "amount": 200000},
    {"category": "Food", "amount": 150000},
    {"category": "Decoration", "amount": 80000},
    {"category": "Photography", "amount": 50000},
    {"category": "Outfits", "amount": 60000},
    {"category": "Makeup", "amount": 30000},
    {"category": "Transport", "amount": 40000},
  ];

  final List<List<Color>> cardGradients = [
    [Colors.pinkAccent, Colors.deepPurpleAccent],
    [Colors.orangeAccent, Colors.redAccent],
    [Colors.tealAccent, Colors.blueAccent],
    [Colors.purpleAccent, Colors.indigoAccent],
    [Colors.greenAccent, Colors.lightBlueAccent],
    [Colors.amberAccent, Colors.cyanAccent],
    [Colors.deepOrangeAccent, Colors.limeAccent],
  ];

  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text("Budget Planner 💰"),
        backgroundColor: Colors.pinkAccent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _budgetItems.length,
        itemBuilder: (context, index) {
          final item = _budgetItems[index];
          final gradient = cardGradients[index % cardGradients.length];
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradient.map((c) => c.withOpacity(0.3)).toList(),
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: gradient.first.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 6),
                  ),
                ],
                border: Border.all(
                  color: isSelected ? Colors.pinkAccent : Colors.transparent,
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                  child: ListTile(
                    leading: Icon(
                      Icons.account_balance_wallet,
                      color: gradient.first,
                      size: 32,
                    ),
                    title: Text(
                      item["category"],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      "Estimated: ₹${item["amount"]}",
                      style: const TextStyle(color: Colors.black54),
                    ),
                    trailing: Icon(
                      isSelected ? Icons.check_circle : Icons.edit,
                      color: isSelected ? Colors.pinkAccent : Colors.pink,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: selectedIndex != null
            ? Colors.pinkAccent
            : Colors.grey,
        icon: const Icon(Icons.arrow_forward, color: Colors.white),
        label: const Text("Next", style: TextStyle(color: Colors.white)),
        onPressed: selectedIndex != null
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GuestListScreen()),
                );
              }
            : null,
      ),
    );
  }
}
