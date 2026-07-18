import 'package:flutter/material.dart';

class Demopage extends StatefulWidget {
  Demopage({super.key});
  @override
  State<Demopage> createState() => _DemopageState();
}

class _DemopageState extends State<Demopage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: SafeArea(
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Name",
                hintText: "Enter your name",
              ),
            ),
            TextField(
              obscureText: obcpass,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter your password",suffixIcon: Icon(Icons.visibility)
              ),
            ),
          ],
        ),
      ),
    );
  }
}
