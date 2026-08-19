import 'package:flutter/material.dart';

class Localwid extends StatelessWidget {
  const Localwid({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: width,
        height: height * 0.3,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(width: 1, color: Colors.green),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: width * 0.15,
                    height:width * 0.15,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.green.withOpacity(0.25),
                    ),
                    child: Icon(
                      Icons.badge_outlined,
                      color: Colors.green,
                      size: 24,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Local Storage",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "We use your browser's local",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "storage to save your",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "preferences (theme settings)",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "and scan history. This data",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "persists on your device and",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "can be deleted through the",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "app settings or your browser",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "settings at any time.",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),
                ],
              ),

              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
