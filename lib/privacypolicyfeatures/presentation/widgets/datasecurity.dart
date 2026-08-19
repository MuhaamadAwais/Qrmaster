import 'package:flutter/material.dart';

class Datasecurity extends StatelessWidget {
  const Datasecurity({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: Colors.white,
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
                      Icons.lock_outline,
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
                    "Data Security",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "Your data security is our",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "priority. All generated QR",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "codes and scan history are",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "stored locally on your device",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "using secure browser storage",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "We do not have access to this",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "data, and it never leaves your",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "device unless you explicitly",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "share it.",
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
