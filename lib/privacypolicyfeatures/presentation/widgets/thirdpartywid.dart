import 'package:flutter/material.dart';

class Thirdpartywid extends StatelessWidget {
  const Thirdpartywid({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: width,
        height: height * 0.25,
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
                      Icons.share_outlined,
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
                    "Third-Party Services",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),

                  SizedBox(height: 5),
                  Text(
                    "QR Master does not use any",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "third-party analytics, tracking,",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "or advertising services. The",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "app functions entirely offline",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "after initial load, ensuring",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),

                  Text(
                    "complete privacy.",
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
