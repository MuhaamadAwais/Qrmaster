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
          child: Icon(Icons.arrow_back, color: Colors.black, size: 24),
        ),
        SizedBox(width: 8),
        Text(
          "Privacy Policy",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
