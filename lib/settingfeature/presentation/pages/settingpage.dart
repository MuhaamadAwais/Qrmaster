import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scannerapp/homefeatures/presentation/pages/homepage.dart';
import 'package:scannerapp/main.dart';
import 'package:scannerapp/settingfeature/presentation/widgets/aboutwid.dart';
import 'package:scannerapp/settingfeature/presentation/widgets/apperancewid.dart';
import 'package:scannerapp/settingfeature/presentation/widgets/datamanagment.dart';
import 'package:scannerapp/settingfeature/presentation/widgets/endtextwid.dart';
import 'package:scannerapp/settingfeature/presentation/widgets/topcontishow.dart';

class Settingpage extends StatefulWidget {
  const Settingpage({super.key});

  @override
  State<Settingpage> createState() => _SettingpageState();
}

class _SettingpageState extends State<Settingpage>
    with TickerProviderStateMixin {
  late AnimationController _fadeanimationtextcontroller;
  late AnimationController _fadeanimationmainconticontroller;
  late AnimationController _apperanceslidecontroller;
  late AnimationController _dataslidecontroller;
  late AnimationController _aboutslidecontroller;
  late Animation<double> _fadeanimationtext;
  late Animation<double> _fadeanimationconti;
  late Animation<Offset> _apperanceslideanimation;
  late Animation<Offset> _datalideanimation;
  late Animation<Offset> _aboutslideanimation;

  @override
  void initState() {
    super.initState();

    _fadeanimationtextcontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 350),
    );

    _fadeanimationmainconticontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 350),
    );

    _apperanceslidecontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );
    _dataslidecontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );
    _aboutslidecontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );

    _fadeanimationtext = Tween<double>(
      begin: -1,
      end: 1,
    ).animate(_fadeanimationtextcontroller);

    _fadeanimationconti = Tween<double>(
      begin: -1,
      end: 1,
    ).animate(_fadeanimationmainconticontroller);

    _apperanceslideanimation = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(_apperanceslidecontroller);

    _datalideanimation = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(_dataslidecontroller);

    _aboutslideanimation = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset.zero,
    ).animate(_aboutslidecontroller);

    _fadeanimationtextcontroller.forward();
    _fadeanimationmainconticontroller.forward();
    _apperanceslidecontroller.forward();
    _dataslidecontroller.forward();
    _aboutslidecontroller.forward();
  }

  @override
  void dispose() {
    _fadeanimationmainconticontroller.dispose();
    _fadeanimationtextcontroller.dispose();
    _apperanceslidecontroller.dispose();
    _dataslidecontroller.dispose();
    _aboutslidecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: Colors.white,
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
                onPressed: () {},
                icon: Icon(Icons.settings_outlined, color: Colors.white),
              ),
            ),
      
            
          ],
      
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Center(
                  child: FadeTransition(
                    opacity: _fadeanimationtext,
                    child: Row(
                      children: [
                        SizedBox(height: 20),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(builder: (context) => MyApp()),(route) => false,
                            );
                          },
                          child: Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                            size: 30,
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Settings",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Topcontishow(fadeanimationmainconti: _fadeanimationconti,),
                SizedBox(height: 5),
                // Apperancewid(apperanceanimation: _apperanceslideanimation),
                SizedBox(height: 5),
                Datamanagment(dataanimation: _datalideanimation),
                SizedBox(height: 5),
                Aboutwid(aboutanimation: _aboutslideanimation),
                SizedBox(height: 15),
                Endtextwid(),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
    );
  }
}