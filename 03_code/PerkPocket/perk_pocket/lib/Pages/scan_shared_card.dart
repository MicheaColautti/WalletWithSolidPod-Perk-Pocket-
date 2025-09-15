import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:perk_pocket/generated/l10n.dart';

class ScanSharedCard extends StatefulWidget {
  final bool returnScanResult;
  const ScanSharedCard({Key? key, this.returnScanResult = false}) : super(key: key);

  @override
  State<ScanSharedCard> createState() => _ScanSharedCardPageState();
}

class _ScanSharedCardPageState extends State<ScanSharedCard> {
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
      appBar: AppBar(
        title: Text(S.of(context).scanSharedQR), // This should match the localization for 'Scan Shared QR'
      ),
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
                    // If returnScanResult is true, return the scanned code
                    Navigator.pop(context, scannedCode);
                  } else {
                    // If it's not the return scan result, you can decide the action here
                    // (e.g., navigate to another page or show a dialog with the QR code data)
                    // For now, it does nothing further.
                  }
                }
              }
            },
          ),
          // Overlay image (optional)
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
                  'assets/scan_code.png', // Your overlay image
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
