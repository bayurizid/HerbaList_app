import 'package:flutter/material.dart';
import 'pages/keluhan_page.dart';

void main() {
  runApp(const HerbaListApp());
}

class HerbaListApp extends StatelessWidget {
  const HerbaListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HerbaList',
      theme: ThemeData(
        primaryColor: const Color(0xFF2E7D32),
        scaffoldBackgroundColor: const Color(0xFFF1F8E9),
        fontFamily: 'Poppins',
      ),
      home: const KeluhanPage(),
    );
  }
}