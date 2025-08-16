import 'package:flutter/material.dart';
// import 'firebase_options.dart'; // Import Firebase Options
import 'package:myapp/home_page.dart'; // Import HomePage
void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(), // Use HomePage as the home screen
    );
  }
}