import 'package:flutter/material.dart';

class Hiostorywid extends StatelessWidget {
  const Hiostorywid({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Container(
      width: double.infinity,
      height: height * 0.4,
      color: Colors.white,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.access_time, color: Colors.green, size: 30),
                SizedBox(width: 10),
                Text(
                  "Scan History",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          Icon(
            Icons.qr_code_scanner_outlined,
            size: 60,
            color: Colors.grey.withOpacity(0.25),
          ),
          SizedBox(height: 20),
          Text(
            "No scans yet.Start scanning QR codes!",
            style: TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 16,
              color: Colors.grey.withOpacity(0.25),
            ),
          ),
        ],
      ),
    );
  }
}
