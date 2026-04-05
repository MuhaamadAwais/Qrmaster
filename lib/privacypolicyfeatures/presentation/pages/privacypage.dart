import 'package:flutter/material.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/cameraperwid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/contentwid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/datasecurity.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/firsttext.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/informationwid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/localwid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/thirdpartywid.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/toptext.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/widgets/yourright.dart';
import 'package:scannerapp/settingfeature/presentation/pages/settingpage.dart';

void main() {
  runApp(MaterialApp(home: Privacypage()));
}

class Privacypage extends StatefulWidget {
  const Privacypage({super.key});

  @override
  State<Privacypage> createState() => _PrivacypageState();
}

class _PrivacypageState extends State<Privacypage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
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

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Toptext(),
                SizedBox(height: 10),
                Firsttext(),
                SizedBox(height: 20),
                Informationwid(),
                SizedBox(height: 10),
                Datasecurity(),
                SizedBox(height: 10),
                Localwid(),
                SizedBox(height: 10),
                Thirdpartywid(),
                SizedBox(height: 10),
                Cameraperwid(),
                SizedBox(height: 10),
                Yourright(),
                SizedBox(height: 10),

                Contentwid(),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
