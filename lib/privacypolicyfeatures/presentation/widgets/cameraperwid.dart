import 'package:flutter/material.dart';

class Cameraperwid extends StatelessWidget {
  const Cameraperwid({super.key});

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
                      Icons.info_outline,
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
                    "Camera Permissions",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "When using the QR scanning",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "feature, we request camera",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "access. Camera feed is",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "processed locally in real-time",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "and is never recorded, stored,",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "or transmitted. You can revoke",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "camera permissions at any",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "time through your device",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "settings.",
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
