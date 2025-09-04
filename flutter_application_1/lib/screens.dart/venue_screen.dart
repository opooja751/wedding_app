// ignore_for_file: deprecated_member_use, use_key_in_widget_constructors, unused_local_variable

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/budget_screen.dart';
import 'package:flutter_application_1/screens.dart/models.dart/venue_model.dart';

class VenueScreen extends StatefulWidget {
  @override
  State<VenueScreen> createState() => _VenueScreenState();
}

class _VenueScreenState extends State<VenueScreen> {
  final List<Venue> venues = [
    Venue(name: 'Royal Palace', location: 'Chennai', price: 200000, capacity: 500),
    Venue(name: 'Golden Hall', location: 'Madurai', price: 150000, capacity: 300),
    Venue(name: 'Lotus Garden', location: 'Coimbatore', price: 180000, capacity: 400),
    Venue(name: 'Moonlight Mansion', location: 'Trichy', price: 220000, capacity: 450),
    Venue(name: 'Emerald Bay', location: 'Pondicherry', price: 250000, capacity: 600),
    Venue(name: 'Sunset Pavilion', location: 'Salem', price: 170000, capacity: 350),
    Venue(name: 'Crystal Courtyard', location: 'Erode', price: 190000, capacity: 420),
    Venue(name: 'Velvet Vibe', location: 'Tirunelveli', price: 160000, capacity: 280),
  ];

  final List<List<Color>> cardGradients = [
    [Colors.pinkAccent, Colors.deepPurpleAccent],
    [Colors.orangeAccent, Colors.redAccent],
    [Colors.tealAccent, Colors.blueAccent],
    [Colors.purpleAccent, Colors.indigoAccent],
    [Colors.greenAccent, Colors.lightBlueAccent],
    [Colors.amberAccent, Colors.cyanAccent],
    [Colors.deepOrangeAccent, Colors.limeAccent],
    [Colors.brown, Colors.orangeAccent],
  ];

  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: const Text('Venues'),
        backgroundColor: Colors.pinkAccent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: venues.length,
        itemBuilder: (context, index) {
          final venue = venues[index];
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
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradient.map((c) => c.withOpacity(0.3)).toList(),
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: gradient.first.withOpacity(0.3),
                    blurRadius: 12,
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
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.location_city, color: gradient.first, size: 32),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                venue.name,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${venue.location} • ₹${venue.price} • ${venue.capacity} guests',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isSelected ? Icons.favorite : Icons.favorite_border,
                          color: Colors.pinkAccent,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: selectedIndex != null ? Colors.pinkAccent : Colors.grey,
        icon: const Icon(Icons.arrow_forward, color: Colors.white),
        label: const Text("Next", style: TextStyle(color: Colors.white)),
        onPressed: selectedIndex != null
            ? () {
                final selectedVenue = venues[selectedIndex!];
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BudgetScreen()),
                );
              }
            : null,
      ),
    );
  }
}
