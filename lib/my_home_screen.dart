import 'dart:math';

import 'package:flutter/material.dart';

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  int leftDice = 1;
  int rightDice = 1;
  void changedDice() {
    setState(() {
      rightDice = Random().nextInt(6) + 1;
      leftDice = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      appBar: AppBar(title: Text("Dice Apps"), centerTitle: true),
      body: Center(
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: changedDice,
                child: Padding(
                  padding: EdgeInsetsGeometry.all(8.0),
                  child: Image.asset("assets/dice$leftDice.png"),
                ),
              ),
            ),
            Expanded(
              child: InkWell(
                onTap: changedDice,
                child: Padding(
                  padding: EdgeInsetsGeometry.all(8.0),
                  child: Image.asset("assets/dice$rightDice.png"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
