import 'package:flutter/material.dart';

class Bottomnavigationclas extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const Bottomnavigationclas({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            navItem(0, Icons.qr_code_outlined, "Generate"),
            navItem(1, Icons.crop_free, "Scan"),
          ],
        ),
      ),
    );
  }

  Widget navItem(int index, IconData icon, String label) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            selectedIndex == index ? Icons.circle : null,
            color: Colors.green,
            size: 8,
          ),
          const SizedBox(height: 5),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: selectedIndex==index?Colors.green:Colors.transparent,
            ),
            child: 
          Icon(icon, size: 30),
          ),
          Text(
            label,
            style: TextStyle(
              color: selectedIndex == index ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
