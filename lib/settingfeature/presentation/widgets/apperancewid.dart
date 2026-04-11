import 'package:flutter/material.dart';

class Apperancewid extends StatefulWidget {
  final Animation<Offset> apperanceanimation;
  const Apperancewid({super.key, required this.apperanceanimation,});

  @override
  State<Apperancewid> createState() => _ApperancewidState();
}

class _ApperancewidState extends State<Apperancewid> {
  bool changevalue = false;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SlideTransition(
      position: widget.apperanceanimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Appearance",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 16,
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
                        width: width * 0.17,
                        height: height * 0.6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.grey.withOpacity(0.25),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.settings_outlined,
                            color: Colors.green,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      flex: 8,
                      child: Text(
                        "Dark Mode",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Switch(

                        value: changevalue,
                        onChanged: (value) {
                          setState(() {
                            changevalue = value;
                          });
                        },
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
