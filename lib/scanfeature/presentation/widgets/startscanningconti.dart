import 'package:flutter/material.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/scanscreen.dart';

class Startscanningconti extends StatelessWidget {
  final Function(String) onScan;

  const Startscanningconti({
    super.key,
    required this.onScan,
  });

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => ScanScreen()),
          );

          // ✅ FIXED CONDITION
          if (result != null) {
            onScan(result); // 🔥 send result back
          }
        },
        child: Container(
          height: height * 0.08,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green, Colors.green.shade900],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(
                Icons.qr_code_scanner_outlined,
                color: Colors.white,
                size: 30,
              ),
              SizedBox(width: 10),
              Text(
                "Start Scanning",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}