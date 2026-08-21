import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:scannerapp/bottomnavigationclas.dart';
import 'package:scannerapp/generatefeature/presentation/provider/qr_provider.dart';
import 'package:scannerapp/homefeatures/presentation/pages/homepage.dart';
import 'package:scannerapp/generatefeature/presentation/pages/generatepages.dart';
import 'package:scannerapp/homefeatures/presentation/provider/homeprovider.dart';
import 'package:scannerapp/navigationprovider.dart';
import 'package:scannerapp/scanfeature/presentation/pages/scanpage.dart';
import 'package:scannerapp/scanfeature/presentation/provider/scanprovider.dart';
import 'package:scannerapp/settingfeature/presentation/provider/settingprovider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => QrProvider()),
        ChangeNotifierProvider(create: (context) => homeprovider()),
        ChangeNotifierProvider(create: (context) => Settingprovider()),
        ChangeNotifierProvider(create: (context) => Navigationprovider()),
        ChangeNotifierProvider(create: (context) => Scanprovider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'QR Master',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = -1;

  final List<Widget> pages = [const Generatepages(), const Scanpage()];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Navigationprovider>(
      builder: (context, navprovider, child) {
        return Scaffold(
          body: navprovider.selectedIndex == -1
              ? const Homepage() // Home screen
              : pages[navprovider.selectedIndex], // Generate or Scan
          bottomNavigationBar: Bottomnavigationclas(
            selectedIndex: navprovider.selectedIndex,
            onTap: (index) {
              navprovider.changeIndex(index);
            },
          ),
        );
      },
    );
  }
}
