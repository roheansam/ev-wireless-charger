import 'package:flutter/material.dart';

class ChargingScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Charging Status")),
      body: Center(
        child: Text(
          "Charging Started ⚡",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}