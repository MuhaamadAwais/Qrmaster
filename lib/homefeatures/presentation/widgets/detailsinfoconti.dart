import 'package:flutter/material.dart';

class Detailsinfoconti extends StatelessWidget {
  const Detailsinfoconti({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          designs(width * 0.25, height * 0.14, "Fast", "Quick Scan", ""),
          designs(width * 0.25, height * 0.14, "Secure", "Safe & ", "Private"),
          designs(width * 0.25, height * 0.14, "Easy", "User ", "Friendly"),
        ],
      ),
    );
  }

  Widget designs(
    double conttiwid,
    double contiheight,
    String maintext,
    String titletext,
    String titlestext,
  ) {
    return Container(
      width: conttiwid,
      height: contiheight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey.shade300.withOpacity(0.25),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            maintext,
            style: TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          Text(
            titletext,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.normal,
              fontSize: 16
            ),
          ),
          Text(
            titlestext,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.normal,
              fontSize: 15
            ),
          ),
        ],
      ),
    );
  }
}
