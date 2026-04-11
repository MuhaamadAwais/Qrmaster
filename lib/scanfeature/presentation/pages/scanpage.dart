import 'package:flutter/material.dart';
import 'package:scannerapp/scanfeature/presentation/pages/modelscan.dart';
import 'package:scannerapp/scanfeature/presentation/pages/scanstorage.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/camerapreviewid.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/hiostorywid.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/startscanningconti.dart';
import 'package:scannerapp/settingfeature/presentation/pages/settingpage.dart';

class Scanpage extends StatefulWidget {
  const Scanpage({super.key});

  @override
  State<Scanpage> createState() => _ScanpageState();
}

List<Modelscan> scanHistory = [];

class _ScanpageState extends State<Scanpage> with TickerProviderStateMixin {
  late AnimationController _iconsanimationController;
  late AnimationController _textsanimationController;
  late Animation<double> _iconsanimation;
  late Animation<double> _textsanimation;
  void loadData() async {
    final data = await ScanStorage.loadScans();
    setState(() {
      scanHistory = data;
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();

    _iconsanimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 350),
    );
    _textsanimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 350),
    );
    _iconsanimation = Tween<double>(
      begin: -1,
      end: 1,
    ).animate(_iconsanimationController);
    _textsanimation = Tween<double>(
      begin: -1,
      end: 1,
    ).animate(_textsanimationController);

    _iconsanimationController.forward();
    _textsanimationController.forward();
  }

  @override
  void dispose() {
    _iconsanimationController.dispose();
    _textsanimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade500,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Icon(Icons.qr_code, color: Colors.green.shade500),
            ),
          ),
        ),
        title: Text(
          "QR Master",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: IconButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Settingpage()));
              },
              icon: Icon(Icons.settings_outlined, color: Colors.white),
            ),
          ),
        ],
      ),

      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Camerapreviewid(
                iconanimation: _iconsanimation,
                textsanimation: _textsanimation,
              ),
              SizedBox(height: 10),
              Startscanningconti(
                onScan: (String result) {
                  setState(() {
                    scanHistory.add(Modelscan(result: result));
                  });
                  ScanStorage.saveScans(scanHistory);
                },
              ),
              SizedBox(height: 10),
              Hiostorywid(scans: scanHistory),
              SizedBox(height: 0),
            ],
          ),
        ),
      ),
    );
  }
}
