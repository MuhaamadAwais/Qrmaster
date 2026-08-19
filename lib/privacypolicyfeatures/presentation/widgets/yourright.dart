import 'package:flutter/material.dart';

class Yourright extends StatelessWidget {
  const Yourright({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        width: double.infinity,
        height: height * 0.29,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [
              Colors.green,
              Colors.green.shade900,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Your Rights",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 8),

              _rightItem(
                "Access and export your scan history",
                "at any time.",
              ),

              const SizedBox(height: 8),

              _rightItem(
                "Delete all stored data through app",
                "settings",
              ),

              const SizedBox(height: 8),

              _rightItem(
                "Use the app completely offline",
              ),

              const SizedBox(height: 8),

              _rightItem(
                "Revoke camera permissions without",
                "affecting other features",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rightItem(String text1, [String? text2]) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 6),
          child: Icon(
            Icons.circle,
            color: Colors.white,
            size: 7,
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text1,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),

              if (text2 != null)
                Text(
                  text2,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}