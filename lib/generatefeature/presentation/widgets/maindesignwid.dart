import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scannerapp/generatefeature/presentation/provider/qr_provider.dart';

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
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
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

    var provider = context.watch<QrProvider>();

    return SingleChildScrollView(
      child: SlideTransition(
        position: widget.textfieldanimation,
        child: Column(
          children: [
            // 🔹 Top Row
            Row(
              children: [
                inputdes(0, width, height, Icons.description_outlined, "Text"),
                const SizedBox(width: 10),
                inputdes(1, width, height, Icons.link_rounded, "URL"),
                const SizedBox(width: 10),
                inputdes(2, width, height, Icons.person_outline, "Contact"),
                const SizedBox(width: 10),
                inputdes(
                  3,
                  width,
                  height,
                  Icons.account_balance_wallet_outlined,
                  "Payment",
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 Input
            bottomWidget(provider.selectedIndex),

            const SizedBox(height: 20),

            // 🔹 Generate Button
            GestureDetector(
              onTap: () {
                if (provider.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.green,
                      behavior: SnackBarBehavior.floating,
                      content: Text("Please enter the data..."),
                    ),
                  );
                } else {
                  context.read<QrProvider>().generateQr(controller.text.trim());
                }
              },
              child: Container(
                width: width*0.85,
                height: height * 0.075,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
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
    int index,
    double width,
    double height,
    IconData icon,
    String text,
  ) {
    var provider = context.watch<QrProvider>();

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          context.read<QrProvider>().changeIndex(index);
          controller.clear();
        },
        child: Container(
          height: height * 0.1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: provider.selectedIndex == index
                ? Colors.green
                : Colors.grey.withOpacity(0.2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: provider.selectedIndex == index
                    ? Colors.white
                    : Colors.black,
              ),
              const SizedBox(height: 5),
              Text(
                text,
                style: TextStyle(
                  color: provider.selectedIndex == index
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Input Box Switch
  Widget bottomWidget(int selectedIndex) {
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

  // 🔹 Input Field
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
          onChanged: (value) {
            context.read<QrProvider>().setText(value);
          },
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder:  OutlineInputBorder(
              borderSide: BorderSide(color: Colors.green, width: 1.5),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }
}
