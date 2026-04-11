import 'package:flutter/material.dart';

class Localwid extends StatelessWidget {
  const Localwid({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: width,
        height: height * 0.35,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(width: 2, color: Colors.green.withOpacity(0.25)),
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
                    width: width * 0.2,
                    height: height * 0.09,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.green.withOpacity(0.25),
                    ),
                    child: Icon(
                      Icons.badge_outlined,
                      color: Colors.green,
                      size: 30,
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
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "We use your browser's local",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "storage to save your",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "preferences (theme settings)",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "and scan history. This data",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "persists on your device and",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "can be deleted through the",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "app settings or your browser",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "settings at any time.",
                    style: TextStyle(color: Colors.black, fontSize: 15),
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
