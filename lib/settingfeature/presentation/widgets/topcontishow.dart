import 'package:flutter/material.dart';

class Topcontishow extends StatelessWidget {
  final Animation<double> fadeanimationmainconti;
  const Topcontishow({super.key, required this.fadeanimationmainconti});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return FadeTransition(
      opacity: fadeanimationmainconti,
      child: SizedBox(
        width: size.width,
        height: size.height * 0.17,
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          clipBehavior: Clip.antiAlias, // 🔥 important for gradient clipping
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green.shade500, Colors.green.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  // 🔹 Icon Box
                  Expanded(
                    flex: 3,
                    child: Container(
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.white,
                      ),
                      child: const Icon(
                        Icons.qr_code_2_outlined,
                        size: 50,
                        color: Colors.green,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // 🔹 Text Section
                  Expanded(
                    flex: 7,
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center, // 🔥 fix alignment
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "QR Master",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 24, // 🔥 reduced for better fit
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Fast, secure & easy QR solution",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
