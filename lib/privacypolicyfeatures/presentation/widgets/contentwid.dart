import 'package:flutter/material.dart';

class Contentwid extends StatelessWidget {
  const Contentwid({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Questions about our Privacy Policy",
          style: TextStyle(color: Colors.black, fontSize: 15),
        ),
        SizedBox(height: 5,),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Contact us at",
                style: TextStyle(color: Colors.black, fontSize: 15),
              ),

              TextSpan(
                text: " Privacy@qrmail.com",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
