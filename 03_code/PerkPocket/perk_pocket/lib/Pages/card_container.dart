import 'package:flutter/material.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/Pages/FullScreenCode.dart';
import 'package:perk_pocket/Pages/card_detail.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:barcode_widget/barcode_widget.dart';
import 'package:perk_pocket/generated/l10n.dart';

class LoyaltyCardContainer extends StatefulWidget {
  final LoyaltyCard loyaltyCard;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;

  final bool disableExpiryStyle;

  const LoyaltyCardContainer({
    Key? key,
    required this.loyaltyCard,
    this.onDelete,
    this.onTap,
    this.onFavoriteToggle,
    this.disableExpiryStyle = false, // default = false
  }) : super(key: key);

  @override
  State<LoyaltyCardContainer> createState() => _LoyaltyCardContainerState();
}

class _LoyaltyCardContainerState extends State<LoyaltyCardContainer> {
  @override
  Widget build(BuildContext context) {
    final card = widget.loyaltyCard;

    final Color baseColor = Color(card.cardColor);
    final Color tintedColor = _tintColor(baseColor, 0.85);
    final Color darkerColor = _darkenColor(baseColor, 0.25);

    final bool isExpiringSoon =
        !widget.disableExpiryStyle && card.isExpiringSoon;
    final bool isExpired = !widget.disableExpiryStyle && card.isExpired;

    return InkWell(
      onTap:
          widget.onTap ??
          () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LoyaltyCardDetail(card: card),
              ),
            );
          },
      child: Container(
        decoration: null,
        child: Opacity(
          opacity: isExpired ? 0.4 : 1.0,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            height: 240,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [tintedColor, darkerColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: const Offset(0, 4),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Stack(
              children: [
                // Subtle radial glow
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [
                          Colors.white.withOpacity(0.15),
                          Colors.transparent,
                        ],
                        center: Alignment.center,
                        radius: 0.8,
                      ),
                    ),
                  ),
                ),

                // Bottom-right barcode & expiry tag
                if (card.barCodeContent.isNotEmpty)
                  Positioned(
                    right: 14,
                    bottom: 14,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (card.expireDate.year >= 2020 &&
                            (card.isExpired || card.isExpiringSoon))
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: card.isExpired ? Colors.grey : Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              card.isExpired
                                  ? S.of(context).expired
                                  : S.of(context).expiringSoon,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        const SizedBox(
                          height: 4,
                        ), // spacing between tag and barcode
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) => FullScreenCode(
                                      codeData: card.barCodeContent,
                                      codeType: CodeType.barcode,
                                      card: card,
                                    ),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(1),
                            color: Colors.white,
                            child: BarcodeWidget(
                              barcode: Barcode.code128(),
                              data: card.barCodeContent,
                              width: 130,
                              height: 40,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // -- Main content --
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.credit_card, color: Colors.white),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Card name
                                Text(
                                  card.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black54,
                                        blurRadius: 3,
                                        offset: const Offset(1, 1),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Card holder
                      Row(
                        children: [
                          const Icon(Icons.person_pin, color: Colors.white70),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              card.cardHolder,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),

                      // Description
                      Expanded(
                        child: Text(
                          card.cardDescription,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 15,
                            shadows: [
                              Shadow(
                                color: Colors.black26,
                                blurRadius: 2,
                                offset: const Offset(1, 1),
                              ),
                            ],
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),

                // Favourite (clickable)
                Positioned(
                  top: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () async {
                      setState(() {
                        card.favourite = !card.favourite;
                      });

                      await card.save();

                      if (widget.onFavoriteToggle != null) {
                        widget.onFavoriteToggle!();
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        card.favourite ? Icons.favorite : Icons.favorite_border,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),

                // Bottom-left QRcode
                if (card.qrCodeContent.isNotEmpty)
                  Positioned(
                    left: 14,
                    bottom: 14,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => FullScreenCode(
                                  codeData: card.qrCodeContent,
                                  codeType: CodeType.qr,
                                  card: card,
                                ),
                          ),
                        );
                      },
                      child: QrImageView(
                        data: card.qrCodeContent,
                        padding: const EdgeInsets.all(1),
                        version: QrVersions.auto,
                        size: 55,
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ),

                // Bottom-right barcode
                if (card.barCodeContent.isNotEmpty)
                  Positioned(
                    right: 14,
                    bottom: 14,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => FullScreenCode(
                                  codeData: card.barCodeContent,
                                  codeType: CodeType.barcode,
                                  card: card,
                                ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.all(1),
                        color: Colors.white,
                        child: BarcodeWidget(
                          barcode: Barcode.code128(),
                          data: card.barCodeContent,
                          width: 130,
                          height: 40,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _tintColor(Color color, double factor) {
    final hsl = HSLColor.fromColor(color);
    final tintedLightness = (hsl.lightness * factor).clamp(0.0, 1.0);
    return hsl.withLightness(tintedLightness).toColor();
  }

  Color _darkenColor(Color color, double factor) {
    final hsl = HSLColor.fromColor(color);
    final darkenedLightness = (hsl.lightness - factor).clamp(0.0, 1.0);
    return hsl.withLightness(darkenedLightness).toColor();
  }
}
