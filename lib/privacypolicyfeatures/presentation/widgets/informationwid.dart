import 'package:flutter/material.dart';

class Informationwid extends StatelessWidget {
  const Informationwid({super.key});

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
                      Icons.remove_red_eye_outlined,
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
                    "Information We Collect",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "QR Master operates primarily",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "as a local application. We do",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "not collect or transmit",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "personal information. All QR",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "codes generated and scanned",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "are processed locally on your",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "device. Scan history is stored",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "only on your device and can",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "be cleared at any time.",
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
