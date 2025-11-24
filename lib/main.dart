import 'package:flutter/material.dart';
import 'HomePage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: Color(0xFFF5F7FA),
        textTheme: TextTheme(
          bodyMedium: TextStyle(fontFamily: "Roboto", fontSize: 16),
        ),
      ),
      home: HomePage(),
    );
  }
}
