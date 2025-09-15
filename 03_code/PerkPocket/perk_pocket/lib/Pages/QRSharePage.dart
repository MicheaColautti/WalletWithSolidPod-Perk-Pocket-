import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'dart:convert';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/generated/l10n.dart';

class QRSharePage extends StatelessWidget {
  final LoyaltyCard card;

  const QRSharePage({Key? key, required this.card}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardData = jsonEncode({
      'name': card.name,
      'cardHolder': card.cardHolder,
      'cardDescription': card.cardDescription,
      'notes': card.notes,
      'regDate': card.regDate.toIso8601String(),
      'expireDate': card.expireDate.toIso8601String(),
      'barCodeContent': card.barCodeContent,
      'qrCodeContent': card.qrCodeContent,
      'cardColor': card.cardColor,
      'neverExpires': card.neverExpires,
    });

    final dataWithPrefix = 'WALLET_CODE' + cardData;

    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).shareViaQR)),
      body: Center(
        child: QrImageView(
          data: dataWithPrefix,
          version: QrVersions.auto,
          size: 300.0,
        ),
      ),
    );
  }
}
