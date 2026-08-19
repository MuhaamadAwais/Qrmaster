import 'package:flutter/material.dart';

class Camerapreviewid extends StatelessWidget {
  final Animation<double> iconanimation;
  final Animation<double> textsanimation;

  const Camerapreviewid({
    super.key,
    required this.iconanimation,
    required this.textsanimation,
  });

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.35,
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.7)),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 40),
            FadeTransition(
              opacity: iconanimation,
              child: Icon(
                Icons.camera_alt_outlined,
                color: Colors.white70,
                size: 24,
              ),
            ),
            SizedBox(height: 10),
            FadeTransition(
              opacity: textsanimation,
              child: Text(
                "Camera Preview",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
            ),
            SizedBox(height: 100),
            // ElevatedButton(
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.green,
            //     padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            //   ),
            //   onPressed: () {},
            //   child: Text(
            //     "Tap to Start Scanning",
            //     style: TextStyle(color: Colors.white, fontSize: 14),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
