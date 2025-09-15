import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'customize_card.dart';
import 'package:perk_pocket/generated/l10n.dart';

class ScanLoyaltyCard extends StatefulWidget {
  final bool returnScanResult;
  const ScanLoyaltyCard({Key? key, this.returnScanResult = false})
    : super(key: key);

  @override
  State<ScanLoyaltyCard> createState() => _ScanLoyaltyCardPageState();
}

class _ScanLoyaltyCardPageState extends State<ScanLoyaltyCard> {
  bool hasNavigated = false;
  final MobileScannerController _controller = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    
    final Size screenSize = MediaQuery.of(context).size;
    final Offset center = screenSize.center(Offset.zero);

    final double scanWidth = screenSize.width * 0.95;
    final double scanHeight = screenSize.height * 0.4;
    final double overlayMargin = 20.0;

    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).scanBarcodeTitle)),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            scanWindow: Rect.fromCenter(
              center: center,
              width: scanWidth,
              height: scanHeight,
            ),
            onDetect: (BarcodeCapture capture) {
              final List<Barcode> barcodes = capture.barcodes;
              if (barcodes.isNotEmpty && !hasNavigated) {
                final Barcode barcode = barcodes.first;
                final String? scannedCode = barcode.rawValue;
                if (scannedCode != null && scannedCode.isNotEmpty) {
                  debugPrint('${S.of(context).scannedCode}: $scannedCode');
                  hasNavigated = true;
                  if (widget.returnScanResult) {
                    // 1 type. return code
                    Navigator.pop(context, scannedCode);
                  } else {
                    //second type, return code and close webcame
                    bool isQRCode =
                        scannedCode.startsWith('http') ||
                        scannedCode.contains('/');
                    Future.delayed(const Duration(milliseconds: 100), () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => CustomizeLoyaltyCard(
                                cardData: scannedCode,
                                barcodeContent: isQRCode ? '' : scannedCode,
                                qrCodeContent: isQRCode ? scannedCode : '',
                              ),
                        ),
                      );
                    });
                  }
                }
              }
            },
          ),

          // Image overlay
          Positioned(
            left: center.dx - scanWidth / 2,
            top: center.dy - scanHeight / 1.5,
            width: scanWidth,
            height: scanHeight,
            child: Container(
              margin: EdgeInsets.all(overlayMargin),
              child: Opacity(
                opacity: 0.5, // Transparency
                child: Image.asset(
                  'assets/scan_code.png',
                  width: scanWidth - 20,
                  height: scanHeight - 10,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}