import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class Qrganeratewid extends StatelessWidget {
  final String data;

  const Qrganeratewid({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return SizedBox(
      height: height * 0.5,
      width: width,
      child: Card(
        elevation: 5,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Center vertically
            crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
            children: [
              // ✅ QR Code Display
              if (data.isNotEmpty)
                Center(
                  child: QrImageView(
                    data: data,
                    version: QrVersions.auto,
                    size: width *0.6, // Adjust size as needed
                  ),
                )
              else
                SizedBox(
                  width: width,
                  height: height * 0.24,
                  child: Center(child: Text("QR code will appear here")),
                ),

              const SizedBox(height: 30),

              // ✅ Action Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  designimplement(width * 0.27, height * 0.1, Icons.logout, 'Save', 1),
                  designimplement(width * 0.27, height * 0.1, Icons.copy_outlined, 'Copy', 0),
                  designimplement(width * 0.27, height * 0.1, Icons.share_outlined, 'Share', 0),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget designimplement(double wid, double hei, IconData iconselect, String textselect, int turnscount) {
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
            child: Icon(iconselect, color: Colors.green,size: 30,),
          ),
          const SizedBox(height: 5),
          Text(
            textselect,
            style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}