import 'package:flutter/material.dart';

class Maindesignwid extends StatefulWidget {
  final Animation<Offset> textfieldanimation;
  final Function(String) onGenerate;

  const Maindesignwid({
    super.key,
    required this.textfieldanimation,
    required this.onGenerate,
  });

  @override
  State<Maindesignwid> createState() => _MaindesignwidState();
}

class _MaindesignwidState extends State<Maindesignwid> {
  int selectedIndex = 0;
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(); // initialize
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: SlideTransition(
        position: widget.textfieldanimation,
        child: Column(
          children: [
            // 🔹 Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                inputdes(
                  0,
                  width * 0.21,
                  height * 0.1,
                  Icons.description_outlined,
                  "Text",
                ),
                SizedBox(width: 12),
                inputdes(
                  1,
                  width * 0.21,
                  height * 0.1,
                  Icons.link_rounded,
                  "URL",
                ),
                SizedBox(width: 12),
                inputdes(
                  2,
                  width * 0.21,
                  height * 0.1,
                  Icons.person_outline,
                  "Contact",
                ),
                SizedBox(width: 12),
                inputdes(
                  3,
                  width * 0.21,
                  height * 0.1,
                  Icons.account_balance_wallet_outlined,
                  "Payment",
                ),
              ],
            ),
            const SizedBox(height: 20),
            // 🔹 Bottom Input
            bottomWidget(),
            const SizedBox(height: 20),
            // 🔹 Generate Button
            GestureDetector(
              onTap: () {
                if (controller.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text(
                        "Please enter the data...",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      backgroundColor: Colors.green,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      dismissDirection:
                          DismissDirection.up,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                } else {
                  widget.onGenerate(controller.text);
                }
              },
              child: Container(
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
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Top Buttons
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
          controller.clear();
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

  // 🔹 Bottom Input Widget
  Widget bottomWidget() {
    switch (selectedIndex) {
      case 0:
        return buildInputBox("Enter your text here...");
      case 1:
        return buildInputBox("example.com");
      case 2:
        return buildInputBox("Name: John Doe");
      case 3:
        return buildInputBox("Payment details or UPI ID");
      default:
        return Container();
    }
  }

  // 🔹 Input Box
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
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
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
    );
  }
}
