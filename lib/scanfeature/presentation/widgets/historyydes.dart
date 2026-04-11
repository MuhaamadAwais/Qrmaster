import 'package:flutter/material.dart';
import 'package:scannerapp/scanfeature/presentation/pages/modelscan.dart';

class Historyydes extends StatelessWidget {
  final Modelscan scans;
  const Historyydes({super.key, required this.scans});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(20)),
      child: Center(child: Text(scans.result)),
    );
  }
}
