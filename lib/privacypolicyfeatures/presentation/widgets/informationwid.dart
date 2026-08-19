import 'package:flutter/material.dart';

class Informationwid extends StatelessWidget {
  const Informationwid({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
                    height: width * 0.15,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.green.withOpacity(0.25),
                    ),
                    child: Icon(
                      Icons.remove_red_eye_outlined,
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
                    "Information We Collect",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "QR Master operates primarily",

                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "as a local application. We do",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "not collect or transmit",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "personal information. All QR",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "codes generated and scanned",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "are processed locally on your",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "device. Scan history is stored",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "only on your device and can",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "be cleared at any time.",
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
