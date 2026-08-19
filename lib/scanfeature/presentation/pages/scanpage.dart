import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scannerapp/scanfeature/presentation/provider/scanprovider.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/camerapreviewid.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/hiostorywid.dart';
import 'package:scannerapp/scanfeature/presentation/widgets/startscanningconti.dart';
import 'package:scannerapp/settingfeature/presentation/pages/settingpage.dart';

class Scanpage extends StatefulWidget {
  const Scanpage({super.key});

  @override
  State<Scanpage> createState() => _ScanpageState();
}

class _ScanpageState extends State<Scanpage> with TickerProviderStateMixin {
  late AnimationController _iconsanimationController;
  late AnimationController _textsanimationController;

  late Animation<double> _iconsanimation;
  late Animation<double> _textsanimation;

  @override
  void initState() {
    super.initState();

    // Load provider data
    Future.microtask(() {
      Provider.of<Scanprovider>(context, listen: false).loadScans();
    });

    // Animation controllers
    _iconsanimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _textsanimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    // Animations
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
            child: Icon(Icons.qr_code, color: Colors.green.shade500),
          ),
        ),
        title: const Text(
          "QR Master",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const Settingpage()),
              );
            },
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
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

              const SizedBox(height: 10),

              // Add scan
              Startscanningconti(
                onScan: (result) {
                  Provider.of<Scanprovider>(
                    context,
                    listen: false,
                  ).addScan(result);
                },
              ),

              const SizedBox(height: 10),

              // History (optimized with Consumer)
              Consumer<Scanprovider>(
                builder: (context, provider, child) {
                  return Hiostorywid(scans: provider.scanHistory);
                },
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
