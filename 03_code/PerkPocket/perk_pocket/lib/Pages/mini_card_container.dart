import 'package:flutter/material.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/Pages/card_detail.dart';
import 'package:perk_pocket/generated/l10n.dart';


class MiniCardContainer extends StatefulWidget {
  final LoyaltyCard loyaltyCard;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;

  const MiniCardContainer({
    Key? key,
    required this.loyaltyCard,
    this.onDelete,
    this.onTap,
    this.onFavoriteToggle,
  }) : super(key: key);

  @override
  State<MiniCardContainer> createState() => _MiniCardContainerState();
}

class _MiniCardContainerState extends State<MiniCardContainer> {
  @override
  Widget build(BuildContext context) {
    final card = widget.loyaltyCard;

    final Color baseColor = Color(card.cardColor);
    final Color tintedColor = _tintColor(baseColor, 0.85);
    final Color darkerColor = _darkenColor(baseColor, 0.25);

    final bool isExpiringSoon = card.isExpiringSoon;
    final bool isExpired = card.isExpired;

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
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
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

                // Expiry Badge (bottom-right)
                if (isExpired || isExpiringSoon)
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isExpired ? Colors.black87 : Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        isExpired
                            ? S.of(context).expired
                            : S.of(context).expiringSoon,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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
                                // Card name (shortened)
                                Text(
                                  card.name.length > 8
                                      ? '${card.name.substring(0, 8)}..'
                                      : card.name,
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
