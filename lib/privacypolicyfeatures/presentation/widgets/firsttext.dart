import 'package:flutter/material.dart';

class Firsttext extends StatelessWidget {
  const Firsttext({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: width,
        height: height * 0.2,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(width: 1, color: Colors.green),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "At QR Master, you privacy is",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              Text(
                "Paramount.This Privacy explains",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              Text(
                "how our application handles your data.",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              Spacer(),
              Text(
                "Last updated : April 1,2026",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
