import 'package:flutter/material.dart';

class Textwidgets extends StatelessWidget {
  final Animation<Offset> slideAnimation;
  const Textwidgets({super.key, required this.slideAnimation,});

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: slideAnimation, // Animation<Offset>
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Welcome to QR",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            "Master",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            "Generate and scan the QR Codes with ease",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.normal,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}