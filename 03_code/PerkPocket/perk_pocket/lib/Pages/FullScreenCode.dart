import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:barcode_widget/barcode_widget.dart';
import 'package:perk_pocket/generated/l10n.dart';
import 'package:perk_pocket/controllers/card_controller.dart'
    as card_controller;
import 'package:perk_pocket/Models/loyalty_card.dart';

enum CodeType { qr, barcode }

class FullScreenCode extends StatefulWidget {
  final String codeData;
  final CodeType codeType;
  final LoyaltyCard card;

  const FullScreenCode({
    Key? key,
    required this.codeData,
    required this.codeType,
    required this.card,
  }) : super(key: key);

  @override
  _FullScreenCodeState createState() => _FullScreenCodeState();
}

class _FullScreenCodeState extends State<FullScreenCode> {
  @override
  void initState() {
    super.initState();
    // Every time a code is opened, the card is considered scanned, so it will show up in the gelocalization section
    // Might need to refresh page or wait a couple of seconds
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await card_controller.LoyaltyCardController().updateCardCoordinates(
        context,
        widget.card,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget codeWidget;
    if (widget.codeType == CodeType.qr) {
      codeWidget = QrImageView(
        data: widget.codeData,
        version: QrVersions.auto,
        size: MediaQuery.of(context).size.width * 0.8,
        backgroundColor: Colors.white,
      );
    } else {
      codeWidget = BarcodeWidget(
        barcode: Barcode.code128(),
        data: widget.codeData,
        width: MediaQuery.of(context).size.width * 0.8,
        height: MediaQuery.of(context).size.width * 0.3,
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).fullscreenView)),
      body: Center(child: codeWidget),
    );
  }
}
