import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens.dart/checklist_screen.dart';
import 'package:flutter_application_1/screens.dart/login_screen.dart';
import 'package:flutter_application_1/screens.dart/models.dart/service.dart/local_storage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget _startScreen = LoginScreen();

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  void _checkLogin() async {
    String? email = await LocalStorage.getEmail();
    if (email != null && email.isNotEmpty) {
      setState(() {
        _startScreen = ChecklistScreen();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: _startScreen);
  }
}
