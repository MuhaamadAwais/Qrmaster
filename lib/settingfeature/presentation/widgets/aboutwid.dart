import 'dart:math';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:scannerapp/privacypolicyfeatures/presentation/pages/privacypage.dart';
import 'package:scannerapp/settingfeature/presentation/provider/settingprovider.dart';

class Aboutwid extends StatefulWidget {
  final Animation<Offset> aboutanimation;
  const Aboutwid({super.key, required this.aboutanimation});

  @override
  State<Aboutwid> createState() => _AboutwidState();
}

class _AboutwidState extends State<Aboutwid> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SlideTransition(
      position: widget.aboutanimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "About",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Container(
              width: width*0.9,
              height: height * 0.35,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: width*0.9,
                    height: height * 0.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              width: width * 0.17,
                              height: height * 0.7,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.grey.withOpacity(0.25),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.info_outline,
                                  color: Colors.green,
                                  size: 24,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          Expanded(
                            flex: 8,
                            child: Text(
                              "App Version",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Expanded(flex: 2, child: Text("1.1.0")),
                        ],
                      ),
                    ),
                  ),

                  Divider(color: Colors.grey, thickness: 2),

                  // privacyy
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Privacypage()),
                      );
                    },
                    child: Container(
                      width: width,
                      height: height * 0.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                width: width * 0.17,
                                height: height * 0.7,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.grey.withOpacity(0.25),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.privacy_tip_outlined,
                                    color: Colors.green,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              flex: 8,
                              child: Text(
                                "Privacy Policy",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: RotatedBox(
                                quarterTurns: 2,
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  size: 24,
                                  color: Colors.grey.withOpacity(0.25),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Divider(color: Colors.grey, thickness: 2),

                  // rate us
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Consumer<Settingprovider>(
                            builder: (context, ratingprovider, child) {
                              return Dialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Container(
                                  width: width * 0.85,
                                  constraints: BoxConstraints(
                                    maxHeight: height * 0.85,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.white,
                                  ),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // Top Stack with green header & star icon
                                        Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Container(
                                              width: double.infinity,
                                              height: height * 0.22,
                                              decoration: BoxDecoration(
                                                color: Colors.green,
                                                borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(20),
                                                  topRight: Radius.circular(20),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 20,
                                              child: Container(
                                                width: 70,
                                                height: 70,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  color: Colors.white,
                                                ),
                                                child: Center(
                                                  child: Icon(
                                                    Icons.star_border,
                                                    size: 30,
                                                    color: Colors.green,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 100,
                                              child: Text(
                                                "Rate QR Master",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 125,
                                              child: Text(
                                                "Your feedback matters to us",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10),

                                        // Question
                                        Text(
                                          "How would you rate your experience?",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                          ),
                                        ),

                                        // Rating Stars
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: List.generate(5, (index) {
                                              return GestureDetector(
                                                onTap: () {
                                                  ratingprovider.rating(
                                                    index + 1,
                                                  );
                                                },
                                                child: Icon(
                                                  index <
                                                          ratingprovider
                                                              .selectedIndex
                                                      ? Icons.star
                                                      : Icons.star_border,
                                                  color:
                                                      index <
                                                          ratingprovider
                                                              .selectedIndex
                                                      ? Colors.amber
                                                      : Colors.grey.shade500,
                                                  size: 30,
                                                ),
                                              );
                                            }),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Tell us more (Optional)",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                ),
                                                textAlign: TextAlign.start,
                                              ),
                                              SizedBox(height: 10),
                                              SizedBox(
                                                width: double.infinity,
                                                height: height * 0.15,
                                                child: TextField(
                                                  onChanged: (value) {
                                                  ratingprovider.feedback(value);
                                                  },
                                                  // expands: true,
                                                  minLines: 1,
                                                  maxLines: 6,
                                                  maxLength: 50,
                                                  decoration: InputDecoration(
                                                    hintText:
                                                        "Share your thoughts,  suggestions, or report issues...",
                                                    hintStyle: TextStyle(
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontSize: 14,
                                                    ),
                                              
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                          borderSide:
                                                              BorderSide(
                                                                color: Colors
                                                                    .grey
                                                                    .shade400,
                                                                width: 1.5,
                                                              ),
                                                        ),
                                              
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                20,
                                                              ),
                                                          borderSide:
                                                              BorderSide(
                                                                color: Colors
                                                                    .green,
                                                                width: 2,
                                                              ),
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: GestureDetector(
                                            onTap: () {

                                              print('Rating: ${ratingprovider.selectedIndex}');
                                              print("feedback: ${ratingprovider.feedbacktext} ");
                                              ratingprovider.reset();
                                              Navigator.pop(context);
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 50,
                                              decoration: BoxDecoration(
                                                color: Colors.green,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Center(
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Transform.rotate(
                                                      angle: 320 * pi / 180,
                                                      child: Icon(
                                                        Icons.send_outlined,
                                                        color: Colors.white,
                                                        size: 30,
                                                      ),
                                                    ),
                                                    SizedBox(width: 5),
                                                    Text(
                                                      "Submit Feedback",
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 30,
                                            right: 30,
                                          ),
                                          child: Divider(
                                            color: Colors.grey.shade400,
                                            thickness: 1.5,
                                          ),
                                        ),
                                        SizedBox(height: 5),

                                        Text(
                                          "Love QR Master? Rate us on:",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),

                                        SizedBox(height: 5),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Container(
                                              height: height * 0.06,
                                              width: width * 0.35,
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade500
                                                    .withOpacity(0.25),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  FaIcon(
                                                    FontAwesomeIcons
                                                        .appStoreIos,
                                                    color: Colors.white,
                                                    size: 30,
                                                  ),
                                                  Text(
                                                    "App Store",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 18,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              height: height * 0.06,
                                              width: width * 0.35,
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade500
                                                    .withOpacity(0.25),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  FaIcon(
                                                    FontAwesomeIcons.googlePlay,
                                                    color: Colors.white,
                                                    size: 30,
                                                  ),
                                                  Text(
                                                    "Play Store",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 18,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 15),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                    child: Container(
                      width: width,
                      height: height * 0.1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.grey.withOpacity(0.25),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.favorite_border_rounded,
                                    color: Colors.green,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                            Expanded(
                              flex: 8,
                              child: Text(
                                "Rate Us",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: RotatedBox(
                                quarterTurns: 2,
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  size: 24,
                                  color: Colors.grey.withOpacity(0.25),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
