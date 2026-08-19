import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

class QrGenerateWid extends StatefulWidget {
  final String data;

  const QrGenerateWid({super.key, required this.data});

  @override
  State<QrGenerateWid> createState() => _QrGenerateWidState();
}

class _QrGenerateWidState extends State<QrGenerateWid> {
  final GlobalKey globalKey = GlobalKey();

  Future<void> _shareQrCode() async {
    try {
      final qrPainter = QrPainter(
        data: widget.data,
        version: QrVersions.auto,
        gapless: false,
        color: Colors.black,
        emptyColor: Colors.white,
      );

      final tempDir = await getTemporaryDirectory();
      final file = await File('${tempDir.path}/qr.png');

      final pngBytes = await qrPainter.toImageData(300); // 300px
      await file.writeAsBytes(pngBytes!.buffer.asUint8List());

      await Share.shareXFiles([XFile(file.path)], text: 'My QR Code');
    } catch (e) {
      print("Error sharing QR code: $e");
    }
  }

  Future<void> copyQrImageToClipboard(String data) async {
    try {
      final qrPainter = QrPainter(
        data: data,
        version: QrVersions.auto,
        gapless: false,
        color: Colors.black,
        emptyColor: Colors.white,
      );

      // Render QR code to image
      final pngBytes = await qrPainter.toImageData(300); // 300px size

      if (pngBytes != null) {
        // On mobile, Clipboard only supports text; show warning
        // On desktop platforms, you could implement proper image clipboard via platform channels
        await Clipboard.setData(
          ClipboardData(
            text: data, // fallback: copy QR data as text
          ),
        );
        print("QR image bytes generated. Copied QR data as text to clipboard.");
      }
    } catch (e) {
      print("Error copying QR image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Center(
      child: SizedBox(
        height: height * 0.4,
        width: width*0.9,
        child: Card(
          elevation: 4,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (widget.data.isNotEmpty)
                  RepaintBoundary(
                    key: globalKey,
                    child: QrImageView(
                      data: widget.data,
                      version: QrVersions.auto,
                      size: width * 0.5,
                    ),
                  )
                else
                  SizedBox(
                    width: width,
                    height: height * 0.24,
                    child: const Center(child: Text("QR code will appear here")),
                  ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    designImplement(
                      width * 0.2,
                      width * 0.2,
                      Icons.copy_outlined,
                      'Copy',
                      0,
                      () {
                        copyQrImageToClipboard(widget.data);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            dismissDirection: DismissDirection.up,
                            duration: const Duration(seconds: 2),
                            content: Text("Copied"),
                          ),
                        );
                      },
                    ),
                    designImplement(
                      width * 0.2,
                      width * 0.2,
                      Icons.share_outlined,
                      'Share',
                      0,
                      _shareQrCode,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget designImplement(
    double wid,
    double hei,
    IconData iconselect,
    String textselect,
    int turnscount,
    VoidCallback ontabs,
  ) {
    return GestureDetector(
      onTap: ontabs,
      child: Container(
        width: wid,
        height: hei,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.25),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RotatedBox(
              quarterTurns: turnscount,
              child: Icon(iconselect, color: Colors.green, size: 30),
            ),
            const SizedBox(height: 5),
            Text(
              textselect,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
