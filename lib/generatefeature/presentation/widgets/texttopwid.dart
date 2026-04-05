import 'package:flutter/material.dart';

class Texttopwid extends StatelessWidget {
  final Animation<Offset> textanimation;
  const Texttopwid({super.key,required this.textanimation});

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: textanimation,
      child: Text(
        "Select QR Type",
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }
}
