import 'package:flutter/material.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/cameraperwid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/datasecurity.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/firsttext.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/informationwid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/localwid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/thirdpartywid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/toptext.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/yourright.dart';
import 'package:scannerapp/settingfeature/presentation/pages/settingpage.dart';

class Privacypage extends StatefulWidget {
  const Privacypage({super.key});

  @override
  State<Privacypage> createState() => _PrivacypageState();
}

class _PrivacypageState extends State<Privacypage> {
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
            fontWeight: FontWeight.w700,
            color: Colors.white,
            fontSize: 18,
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

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SizedBox(height: 20),
                Toptext(),
                SizedBox(height: 5),
                Firsttext(),
                SizedBox(height: 10),
                Informationwid(),
                SizedBox(height: 5),
                Datasecurity(),
                SizedBox(height: 5),
                Localwid(),
                SizedBox(height: 05),
                Thirdpartywid(),
                SizedBox(height: 05),
                Cameraperwid(),
                SizedBox(height: 05),
                Yourright(),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
