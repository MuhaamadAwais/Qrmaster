import 'package:flutter/material.dart';

class Qrganeratewid extends StatelessWidget {
  const Qrganeratewid({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SizedBox(
      height: height * 0.5,
      width: width,
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          height: height * 0.4,
          width: width,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SizedBox(height: 15),
                SizedBox(
                  height: height * 0.24,
                  width: width,
                  child: Image.network(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTp1DINLlM6OFpZfYYANx-O9J42rhCWnQIt4A&s",
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    designimplement(
                      width * 0.27,
                      height * 0.1,
                      Icons.login,
                      'Save',
                      1,
                    ),

                    designimplement(
                      width * 0.27,
                      height * 0.1,
                      Icons.copy_outlined,
                      'Copy',
                      0,
                    ),

                    designimplement(
                      width * 0.27,
                      height * 0.1,
                      Icons.share_outlined,
                      'Share',
                      0,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget designimplement(
    double wid,
    double hei,
    IconData iconselect,
    String textselect,
    int turnscount,
  ) {
    return Container(
      width: wid,
      height: hei,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          RotatedBox(
            quarterTurns: turnscount,
            child: Icon(iconselect, color: Colors.green),
          ),
          Text(
            textselect,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold,fontSize: 16),
          ),
        ],
      ),
    );
  }
}
