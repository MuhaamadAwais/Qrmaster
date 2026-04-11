import 'package:flutter/material.dart';

class Thirdpartywid extends StatelessWidget {
  const Thirdpartywid({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: width,
        height: height * 0.3,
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
                      Icons.share_outlined,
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
                    "Third-Party Services",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "QR Master does not use any",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "third-party analytics, tracking,",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "or advertising services. The",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "app functions entirely offline",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "after initial load, ensuring",
                    style: TextStyle(color: Colors.black, fontSize: 15),
                  ),

                  Text(
                    "complete privacy.",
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
