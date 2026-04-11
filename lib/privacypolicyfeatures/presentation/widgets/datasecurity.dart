import 'package:flutter/material.dart';

class Datasecurity extends StatelessWidget {
  const Datasecurity({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white,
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
                      Icons.lock_outline,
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
                    "Data Security",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "Your data security is our",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "priority. All generated QR",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "codes and scan history are",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "stored locally on your device",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "using secure browser storage",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "We do not have access to this",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "data, and it never leaves your",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "device unless you explicitly",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "share it.",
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
