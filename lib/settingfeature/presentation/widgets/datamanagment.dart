import 'package:flutter/material.dart';

class Datamanagment extends StatefulWidget {
  final Animation<Offset> dataanimation;
  const Datamanagment({super.key,required this.dataanimation});

  @override
  State<Datamanagment> createState() => _DatamanagmentState();
}

class _DatamanagmentState extends State<Datamanagment> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SlideTransition(
      position: widget.dataanimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Data Managment",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 16
              ),
            ),
          ),
          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              width: width,
              height: height * 0.1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        width: width * 0.7,
                        height: height * 0.6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.grey.withOpacity(0.25),
                        ),
                        child: Center(
                          child: Icon(Icons.delete_outline, color: Colors.red, size: 40),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      flex: 8,
                      child: Text(
                        "Clear All History",
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: RotatedBox(
                        quarterTurns: 2,
                        child: Icon(Icons.arrow_back_ios,color: Colors.grey.withOpacity(0.25),),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
