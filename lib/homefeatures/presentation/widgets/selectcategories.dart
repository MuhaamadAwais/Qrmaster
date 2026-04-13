import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scannerapp/generatefeature/presentation/pages/generatepages.dart';
import 'package:scannerapp/homefeatures/presentation/provider/homeprovider.dart';
import 'package:scannerapp/scanfeature/presentation/pages/scanpage.dart';

class Selectcategories extends StatefulWidget {
  final Animation<Offset> leftanimation;
  final Animation<Offset> rightanimation;
  const Selectcategories({
    super.key,
    required this.leftanimation,
    required this.rightanimation,
  });

  @override
  State<Selectcategories> createState() => _SelectcategoriesState();
}

class _SelectcategoriesState extends State<Selectcategories> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final provider = Provider.of<homeprovider>(context);
    return Column(
      children: [
        selectdesign(
          0,
          width,
          height * 0.2,
          Icons.qr_code_outlined,
          "Generate QR",
          "code",
          "Create custome QR",
          "codes for text,URLs,",
          "and more",
          () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => Generatepages()),
              (route) => false,
            );
          },
          widget.leftanimation,
          provider,
        ),

        selectdesign(
          1,
          width,
          height * 0.2,
          Icons.crop_free,
          "Scan QR ",
          "Code",
          "Quickly scan and",
          "decode QR codes with,",
          "your camera ",
          () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => Scanpage()),
              (route) => false,
            );
          },
          widget.rightanimation,
          provider,
        ),
      ],
    );
  }

  Widget selectdesign(
    int index,
    double wid,
    double hei,
    IconData iconconti,
    String firsttext,
    String secondtext,
    String thirdtext,
    String fourthtext,
    String fifthtext,
    VoidCallback ontab,
    Animation<Offset> animation,
    homeprovider provider,
  ) {
    bool isHovering = provider.hoverIndex == index;

    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: MouseRegion(
            onEnter: (event) => provider.setHove(index),
            onExit: (event) => provider.clearHove(),
            child: GestureDetector(
              onTap: () {
                provider.setselected(index);
                ontab();
              },

              onTapDown: (_) =>
                  setState(() => isHovering = true), // 📱 mobile press
              onTapUp: (_) => setState(() => isHovering = false),
              onTapCancel: () => setState(() => isHovering = false),
              child: SlideTransition(
                position: animation,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: isHovering ? 12 : 5, // 🔥 works now
                    child: Stack(
                      children: [
                        Container(
                          width: wid,
                          height: hei,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.white,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 4,
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Container(
                                    height: 120,
                                    width: 120,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.green,
                                          Colors.green.shade900,
                                        ],
                                      ),
                                    ),
                                    child: Icon(
                                      iconconti,
                                      color: Colors.white,
                                      size: 70,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 6,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      firsttext,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      secondtext,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(thirdtext),
                                    Text(fourthtext),
                                    Text(fifthtext),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // 🔥 show icon on hover
                        if (isHovering)
                          Positioned(
                            top: 60,
                            right: 20,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Icon(
                                Icons.auto_awesome_outlined,
                                size: 30,
                                color: Colors.amber,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
