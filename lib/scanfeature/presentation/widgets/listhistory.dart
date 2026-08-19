import 'package:flutter/material.dart';
import 'package:scannerapp/scanfeature/presentation/pages/modelscan.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/historyydes.dart';

class Listhistory extends StatelessWidget {
  final List<Modelscan> scans;

  const Listhistory({super.key, required this.scans});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemBuilder: (context, index) => Historyydes(scans: scans[index]),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: scans.length,
    );
  }
}