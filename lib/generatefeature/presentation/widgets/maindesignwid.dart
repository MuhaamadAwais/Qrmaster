import 'package:flutter/material.dart';

class Maindesignwid extends StatefulWidget {
  final Animation<Offset> textfieldanimation;
  const Maindesignwid({super.key, required this.textfieldanimation});

  @override
  State<Maindesignwid> createState() => _MaindesignwidState();
}

class _MaindesignwidState extends State<Maindesignwid> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: SingleChildScrollView(
        child: SlideTransition(
          position: widget.textfieldanimation,
          child: Column(
            children: [
              /// 🔹 Top Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  inputdes(
                    0,
                    width * 0.2,
                    height * 0.1,
                    Icons.description_outlined,
                    "Text",
                  ),
                  inputdes(
                    1,
                    width * 0.2,
                    height * 0.1,
                    Icons.link_rounded,
                    "URL",
                  ),
                  inputdes(
                    2,
                    width * 0.2,
                    height * 0.1,
                    Icons.person_outline,
                    "Contact",
                  ),
                  inputdes(
                    3,
                    width * 0.2,
                    height * 0.1,
                    Icons.account_balance_wallet_outlined,
                    "Payment",
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔹 Dynamic Bottom
              bottomWidget(),

              const SizedBox(height: 20),

              /// 🔹 Button
              Container(
                width: width,
                height: height * 0.08,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.green, Colors.green.shade900],
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Generate QR Code",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 Top Containers
  Widget inputdes(
    int selectIndex,
    double wid,
    double hei,
    IconData icon,
    String text,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        setState(() {
          selectedIndex = selectIndex;
        });
      },
      child: Container(
        width: wid,
        height: hei,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: selectedIndex == selectIndex
              ? Colors.green
              : Colors.grey.withOpacity(0.2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: selectedIndex == selectIndex ? Colors.white : Colors.black,
            ),
            const SizedBox(height: 5),
            Text(
              text,
              style: TextStyle(
                color: selectedIndex == selectIndex
                    ? Colors.white
                    : Colors.black,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Bottom UI Change
  Widget bottomWidget() {
    switch (selectedIndex) {
      case 0:
        return buildInputBox("Enter your text here...");

      case 1:
        return buildInputBox("example.com");

      case 2:
        return buildInputBox("Name:one Doe");

      case 3:
        return buildInputBox("Payment details or Upi ID");

      default:
        return Container();
    }
  }

  /// 🔹 Reusable Input Box
  Widget buildInputBox(String hint) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 100),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey.withOpacity(0.2),
        border: Border.all(color: Colors.grey),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text("Enter Data"),
            ),
            SizedBox(
              height: 45,
              child: TextField(
                decoration: InputDecoration(
                  hintText: hint,
                  filled: true, // 👈 important
                  fillColor: Colors.white, // 👈 white background
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
