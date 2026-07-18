import 'package:day9appui/buslistpage.dart';
import 'package:day9appui/dashboard.dart';
import 'package:day9appui/demo.dart';
import 'package:day9appui/driverslistpage.dart';
import 'package:day9appui/facultylistpage.dart';

import 'package:day9appui/studentlistpage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'College Bus',
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),
      home: DashboardScreen(),
    );
  }
}