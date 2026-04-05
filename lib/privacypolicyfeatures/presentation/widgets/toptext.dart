import 'package:flutter/material.dart';
import 'package:scannerapp/settingfeature/presentation/pages/settingpage.dart';

class Toptext extends StatelessWidget {
  const Toptext({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => Settingpage()));
          },
          child: Icon(Icons.arrow_back, color: Colors.black, size: 50),
        ),
        SizedBox(width: 10),
        Icon(Icons.privacy_tip_outlined, color: Colors.green, size: 50),
        SizedBox(width: 10),
        Text(
          "Privacy Policy",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
