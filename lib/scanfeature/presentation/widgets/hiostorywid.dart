import 'package:flutter/material.dart';
import 'package:scannerapp/scanfeature/presentation/pages/modelscan.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/historyydes.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/listhistory.dart';

class Hiostorywid extends StatelessWidget {
  final List<Modelscan> scans;

  const Hiostorywid({super.key,required this.scans});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Container(
      width: double.infinity,
      height: height * 0.4,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Icon(Icons.access_time, color: Colors.green, size: 30),
                const SizedBox(width: 10),
                const Text(
                  "Scan History",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: scans.isNotEmpty
                ? Listhistory(scans: scans)
                : _buildEmptyState(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.qr_code_scanner_outlined,
          color: Colors.grey.withOpacity(0.5),
          size: 60,
        ),
        const SizedBox(height: 20),
        Text(
          "No scans yet. Start scanning QR codes!",
          style: TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 16,
            color: Colors.grey.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}
