import 'package:flutter/material.dart';

class Endtextwid extends StatelessWidget {
  const Endtextwid({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min, // keeps it compact
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Made with "),
              Icon(Icons.favorite, color: Colors.red, size: 18),
              Text(" for QR enthusiasts"),
            ],
          ),

          SizedBox(height: 8), // spacing

          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.favorite, color: Colors.red, size: 18),
              SizedBox(width: 5),
              Text(" 2026 QR Master. All rights reserved."),
            ],
          ),
        ],
      ),
    );
  }
}
