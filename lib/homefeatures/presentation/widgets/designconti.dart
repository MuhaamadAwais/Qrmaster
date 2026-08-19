import 'package:flutter/material.dart';

class Designconti extends StatefulWidget {
  final Animation<double> turnsset;
  final Animation<double> fadetranction;
  const Designconti({
    super.key,
    required this.turnsset,
    required this.fadetranction,
  });

  @override
  State<Designconti> createState() => _DesigncontiState();
}

class _DesigncontiState extends State<Designconti> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SizedBox(
      width: width * 0.3,
      height:width * 0.3,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          FadeTransition(
            opacity: widget.fadetranction,
            child: SizedBox(
              width: width * 0.37,
              height: height * 0.17,
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      colors: [Colors.green.shade500, Colors.green.shade900],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Icon(Icons.qr_code, color: Colors.white, size: 40),
                ),
              ),
            ),
          ),
          Positioned(
            right: -10,
            child: Align(
              alignment: Alignment.topRight,
              child: SizedBox(
                width: 30,
                height: 30,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.amber,
                  ),
                  child: RotationTransition(
                    turns: widget.turnsset,
                    child: Icon(
                      Icons.auto_awesome_outlined,
                      color: Colors.white,
                     size: 18,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
