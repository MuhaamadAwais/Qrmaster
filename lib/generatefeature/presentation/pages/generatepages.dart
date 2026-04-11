import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scannerapp/generatefeature/presentation/widgets/maindesignwid.dart';
import 'package:scannerapp/generatefeature/presentation/widgets/qrganeratewid.dart';
import 'package:scannerapp/generatefeature/presentation/widgets/texttopwid.dart';
import 'package:scannerapp/settingfeature/presentation/pages/settingpage.dart';

class Generatepages extends StatefulWidget {
  const Generatepages({super.key});

  @override
  State<Generatepages> createState() => _GeneratepagesState();
}

class _GeneratepagesState extends State<Generatepages>
    with TickerProviderStateMixin {
  late AnimationController _textanimationController;
  late AnimationController _fieldsanimationController;
  late Animation<Offset> textanimation;
  late Animation<Offset> fieldsanimation;

  String qrData = "";

  @override
  void initState() {
    super.initState();
    _textanimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );
    _fieldsanimationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );

    textanimation = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(_textanimationController);
    fieldsanimation = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(_fieldsanimationController);

    _textanimationController.forward();
    _fieldsanimationController.forward();
  }

  @override
  void dispose() {
    _fieldsanimationController.dispose();
    _textanimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
       statusBarColor: Colors.transparent
,
    ));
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
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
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
        child: Container(
          color: Colors.white,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Texttopwid(textanimation: textanimation),
                  ),
                  Maindesignwid(
                    textfieldanimation: fieldsanimation,
                    onGenerate: (value) {
                      setState(() {
                        qrData = value;
                      });
                    },
                  ),
                  if (qrData.isNotEmpty) QrGenerateWid(data: qrData),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
