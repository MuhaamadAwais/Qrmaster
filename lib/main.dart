import 'package:flutter/material.dart';
import 'package:scannerapp/bottomnavigationclas.dart';
import 'package:scannerapp/homefeatures/presentation/pages/homepage.dart';
import 'package:scannerapp/generatefeature/presentation/pages/generatepages.dart';
import 'package:scannerapp/scanfeature/presentation/pages/scanpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QR Master',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = -1; // -1 = Home screen

  final List<Widget> pages = [
    const Generatepages(),
    const Scanpage(),
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: selectedIndex == -1
            ? const Homepage() // Home screen
            : pages[selectedIndex], // Generate or Scan
        bottomNavigationBar: Bottomnavigationclas(
          selectedIndex: selectedIndex,
          onTap: onItemTapped,
        ),
      ),
    );
  }
}