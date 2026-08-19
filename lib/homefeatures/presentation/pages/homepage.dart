import 'package:flutter/material.dart';
import 'package:scannerapp/homefeatures/presentation/widgets/designconti.dart';
import 'package:scannerapp/homefeatures/presentation/widgets/detailsinfoconti.dart';
import 'package:scannerapp/homefeatures/presentation/widgets/selectcategories.dart';
import 'package:scannerapp/homefeatures/presentation/widgets/textwidgets.dart';
import 'package:scannerapp/settingfeature/presentation/pages/settingpage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with TickerProviderStateMixin {
  late AnimationController _animationcontroller;
  late Animation<double> _rotatwionanimation;
  late AnimationController _animationfadecontoleer;
  late Animation<double> _fadeanimation;
  late AnimationController _animationscalecontroller;
  late Animation<Offset> _animationslidee;

  late AnimationController _animationcontileftcontoller;
  late AnimationController _animationcontirightcontoller;

  late Animation<Offset> _animationleft;
  late Animation<Offset> _animationright;

  @override
  void initState() {
    super.initState();
    _animationcontroller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _rotatwionanimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_animationcontroller);
    _animationcontroller.repeat();

    _animationfadecontoleer = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );

    _fadeanimation = Tween<double>(
      begin: -1,
      end: 1,
    ).animate(_animationfadecontoleer);
    _animationfadecontoleer.forward();

    _animationscalecontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );

    _animationslidee = Tween<Offset>(begin: Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animationscalecontroller,
            curve: Curves.bounceOut,
          ),
        );
    _animationscalecontroller.forward();

    _animationcontileftcontoller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600),
    );
    _animationleft = Tween<Offset>(
      begin: Offset(1, 0),
      end: Offset.zero,
    ).animate(_animationcontileftcontoller);
    _animationcontileftcontoller.forward();

    _animationcontirightcontoller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600),
    );
    _animationright = Tween<Offset>(
      begin: Offset(-1, 0),
      end: Offset.zero,
    ).animate(_animationcontirightcontoller);
    _animationcontirightcontoller.forward();
  }

  int selectedIndex = -1;

  @override
  void dispose() {
    _animationcontroller.dispose();
    _animationfadecontoleer.dispose();
    _animationscalecontroller.dispose();
    _animationcontileftcontoller.dispose();
    _animationcontirightcontoller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => Settingpage()),
                  );
                },
                icon: Icon(Icons.settings_outlined, color: Colors.white),
              ),
            ),
          ],
        ),

        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20),
                Designconti(
                  turnsset: _rotatwionanimation,
                  fadetranction: _fadeanimation,
                ),
                SizedBox(height: 20),
                Textwidgets(slideAnimation: _animationslidee),
                SizedBox(height: 20),
                Selectcategories(
                  leftanimation: _animationleft,
                  rightanimation: _animationright,
                ),
                SizedBox(height: 10),
                Detailsinfoconti(),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      );
  }
}
