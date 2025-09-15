import 'package:flutter/material.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/Pages/card_container.dart';
import 'package:perk_pocket/Pages/customize_card.dart';
import 'package:perk_pocket/controllers/card_controller.dart';
import 'package:perk_pocket/generated/l10n.dart';
import 'package:perk_pocket/Pages/QRSharePage.dart';
import 'package:solidpod/solidpod.dart';

class SoftGradientClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height * 0.8);
    path.cubicTo(
      size.width * 0.7,
      size.height,
      size.width * 0.2,
      size.height,
      0,
      size.height * 0.8,
    );
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class LoyaltyCardDetail extends StatefulWidget {
  final LoyaltyCard card;

  const LoyaltyCardDetail({Key? key, required this.card}) : super(key: key);

  @override
  State<LoyaltyCardDetail> createState() => _LoyaltyCardDetailState();
}

class _LoyaltyCardDetailState extends State<LoyaltyCardDetail> {
  final LoyaltyCardController _cardController = LoyaltyCardController();

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      // ---------- Softer AppBar ----------
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        // Angoli arrotondati in basso
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: S.of(context).editCard, //not shown, leave in eng.
            onPressed: () async {
              final updatedCard = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => CustomizeLoyaltyCard(
                        existingCard: widget.card,
                        cardData: widget.card.description,
                        barcodeContent: widget.card.barCodeContent,
                        qrCodeContent: widget.card.qrCodeContent,
                      ),
                ),
              );
              if (updatedCard != null) {
                Navigator.pop(context, true);
              }
            },
          ),
        ],
        centerTitle: true,
        title: Text(S.of(context).loyaltyCardDetail),
      ),
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: SoftGradientClipper(),
              child: Container(
                height: screenSize.height * 0.23,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: screenSize.height * 0.23,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(color: Colors.white),
          ),

          Positioned(
            top: screenSize.height * 0.08,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: 370,
                height: 220,
                child: LoyaltyCardContainer(
                  loyaltyCard: widget.card,
                  onTap: () {},
                  onDelete: () {},
                  onFavoriteToggle: () {},
                ),
              ),
            ),
          ),

          Positioned(
            top: screenSize.height * 0.34,
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.card.isExpired || widget.card.isExpiringSoon)
                    _buildExpiryWarning(context),
                  _buildCardDataSection(),
                  const SizedBox(height: 24),
                  _buildBottomButtons(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Sezione con i dati (nome, holder, date, note, immagini, ecc.)
  Widget _buildCardDataSection() {
    final card = widget.card;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).name + ": ${card.name}",
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),

        Text(
          S.of(context).holder + ": ${card.cardHolder}",
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 10),

        Text(
          S.of(context).description + ": ${card.cardDescription}",
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 10),

        Text(
          S.of(context).notes + ": ${card.notes}",
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 10),

        Text(
          '${S.of(context).registered}: ${DateFormat('yyyy-MM-dd').format(card.regDate)}',
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 10),

        if (!card.neverExpires)
          Text(
            '${S.of(context).expires}: ${DateFormat('yyyy-MM-dd').format(card.expireDate)}',
            style: const TextStyle(fontSize: 16),
          ),
        const SizedBox(height: 10),

        if (card.neverExpires)
          Text(
            S.of(context).neverExpires,
            style: const TextStyle(fontSize: 16),
          ),
        const SizedBox(height: 10),

        if (card.frontImgPath.isNotEmpty) ...[
          Text(
            S.of(context).frontImage,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Image.file(File(card.frontImgPath), height: 150),
          const SizedBox(height: 10),
        ],

        if (card.backImgPath.isNotEmpty) ...[
          Text(
            S.of(context).backImage,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Image.file(File(card.backImgPath), height: 150),
        ],
      ],
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Share
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => QRSharePage(card: widget.card)),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black45,
                  offset: Offset(0, 2),
                  blurRadius: 3,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.qr_code, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text(
                  S.of(context).share,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 16),

        const SizedBox(width: 16), // Gap before delete
        // Delete
        GestureDetector(
          onTap: () async {
            final confirm = await showDialog<bool>(
              context: context,
              builder:
                  (_) => AlertDialog(
                    title: Text(S.of(context).delete),
                    content: Text(S.of(context).confirmDelete),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(S.of(context).cancel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(S.of(context).delete),
                      ),
                    ],
                  ),
            );

            if (confirm == true) {
              try {
                print("IN TRY");
                final podFileName = widget.card.name;
                print(podFileName);
                if (podFileName.isNotEmpty) {
                  final sanitizedName = podFileName.replaceAll(' ', '_');
                  final filePath =
                      'perk_pocket/data/perk-pocket/$sanitizedName.ttl';
                  final fullUrl = await getFileUrl(filePath);
                  print("Deleting from: $fullUrl");

                  await deleteFile(filePath);
                  print("Deleted from Solid Pod: $podFileName.ttl");
                } else {
                  print("podfilename is empty");
                }
              } catch (e) {
                debugPrint("Solid delete failed: $e");
              }

              await _cardController.deleteLoyaltyCard(widget.card.id);
              if (!context.mounted) return;
              Navigator.pop(context, true);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black45,
                  offset: Offset(0, 2),
                  blurRadius: 3,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.delete, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Text(
                  S.of(context).delete,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExpiryWarning(BuildContext context) {
    final card = widget.card;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: card.isExpired ? Colors.grey.shade200 : Colors.red.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: card.isExpired ? Colors.grey : Colors.red,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                card.isExpired ? Icons.warning_amber : Icons.access_time,
                color: card.isExpired ? Colors.black87 : Colors.red,
              ),
              const SizedBox(width: 8),
              Text(
                card.isExpired
                    ? S.of(context).cardHasExpired
                    : S.of(context).cardExpiringSoon,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.calendar_today),
                label: Text(S.of(context).updateExpiry),
                onPressed: () => _updateExpiryDate(context),
              ),
              OutlinedButton.icon(
                icon: const Icon(Icons.delete),
                label: Text(S.of(context).delete),
                onPressed: () => _deleteCardFromDetail(context),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _updateExpiryDate(BuildContext context) async {
    final DateTime? newDate = await showDatePicker(
      context: context,
      initialDate: widget.card.expireDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (newDate != null) {
      setState(() {
        widget.card.expireDate = newDate;
      });
      await widget.card.save();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).cardUpdatedSuccessfully)),
      );

      await Future.delayed(const Duration(milliseconds: 300));
      if (mounted) Navigator.pop(context, true);
    }
  }

  void _deleteCardFromDetail(BuildContext context) async {
    await widget.card.delete();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(S.of(context).loyaltyCardDeleted)));

    Navigator.pop(context, true);
  }
}
