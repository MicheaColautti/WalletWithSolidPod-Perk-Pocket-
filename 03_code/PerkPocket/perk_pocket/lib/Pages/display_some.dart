import 'package:geolocator/geolocator.dart';
import 'package:perk_pocket/controllers/card_controller.dart';
import 'package:flutter/material.dart';
import 'package:perk_pocket/Pages/card_container.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/Pages/scan_card.dart';
import 'package:perk_pocket/Pages/card_detail.dart';
import 'package:perk_pocket/generated/l10n.dart';

class DisplaySome extends StatefulWidget {
  const DisplaySome({Key? key}) : super(key: key);

  @override
  State<DisplaySome> createState() => _DisplaySomeState();
}

class _DisplaySomeState extends State<DisplaySome>
    with SingleTickerProviderStateMixin {
  late LoyaltyCardController _controller;
  late Future<List<LoyaltyCard>> _futureCards;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  @override
  void initState() {
    super.initState();

    _controller = LoyaltyCardController();
    _futureCards = _controller.getLoyaltyCards();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
  }

  void _fetchCards() {
    setState(() {
      _futureCards =
          _controller
              .getLoyaltyCards(); // or getFavoriteCards if that's your filter
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _deleteCard(int cardId) async {
    await _controller.deleteLoyaltyCard(cardId);
    setState(() {
      _futureCards = _controller.getLoyaltyCards();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          S.of(context).loyaltyCardDeleted,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(S.of(context).appTitle),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar(String title) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      actions: [
        // Add card button that launches QR scanner
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ScanLoyaltyCard(),
              ),
            ).then((_) => _fetchCards());
          },
          child: Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(6),
            child: const Icon(
              Icons.add_circle,
              color: Color.fromARGB(221, 255, 255, 255),
              size: 36, // Increased from 28 to 36
            ), /////////////changed this
          ),
        ),
      ],
    );
  }

  //obtain current position.
  Future<List<LoyaltyCard>> getNearbyCards(List<LoyaltyCard> allCards) async {
    Position currentPosition = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    return allCards.where((card) {
      card.favourite == false;
      if (card.lastUsedAt.isEmpty) return false;
      final parts = card.lastUsedAt.split(',');
      if (parts.length < 2) return false;
      final cardLat = double.tryParse(parts[0]);
      final cardLon = double.tryParse(parts[1]);
      if (cardLat == null || cardLon == null) return false;
      // Distance in meters, 100 is good?
      double distance = Geolocator.distanceBetween(
        currentPosition.latitude,
        currentPosition.longitude,
        cardLat,
        cardLon,
      );
      return distance <= 100;
    }).toList();
  }

  Widget _buildBody() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF59C173), Color(0xFFa17fe0), Color(0xFF5D26C1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: FutureBuilder<List<LoyaltyCard>>(
          future: _futureCards,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return _buildEmptyState();
            }

            final allCards = snapshot.data!;
            _animationController.forward();

            // Example: filter favorites
            final favorites =
                allCards.where((c) => c.favourite == true).toList();

            return FadeTransition(
              opacity: _fadeAnimation,
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                children: [
                  // Favorites Section
                  _buildSectionHeader("", Icons.favorite, Colors.redAccent),
                  if (favorites.isNotEmpty)
                    ...favorites.map((c) => _buildElevatedCardItem(c)).toList()
                  else
                    _buildNoCardsPlaceholder(S.of(context).noFavoritesYet),

                  // Nerby section
                  _buildSectionHeader("", Icons.pin_drop, Colors.orange),

                  FutureBuilder<List<LoyaltyCard>>(
                    future: getNearbyCards(allCards),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return _buildNoCardsPlaceholder(
                          snapshot.error.toString(),
                        );
                      } else {
                        final nearbyCards = snapshot.data!;
                        if (nearbyCards.isNotEmpty) {
                          return Column(
                            children:
                                nearbyCards
                                    .map((c) => _buildElevatedCardItem(c))
                                    .toList(),
                          );
                        } else {
                          return _buildNoCardsPlaceholder(
                            S.of(context).noLocationBasedCardsYet,
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Divider(thickness: 1, color: Colors.white.withOpacity(0.5)),
          ),
          const SizedBox(width: 1),
          Icon(icon, color: iconColor),
          const SizedBox(width: 1),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Divider(thickness: 1, color: Colors.white.withOpacity(0.5)),
          ),
        ],
      ),
    );
  }

  Widget _buildElevatedCardItem(LoyaltyCard card) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: LoyaltyCardContainer(
          loyaltyCard: card,
          onDelete: () => _deleteCard(card.id),
          onTap: () async {
            final shouldRefresh = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LoyaltyCardDetail(card: card)),
            );

            if (shouldRefresh == true) {
              _fetchCards(); // Refresh DisplaySome
            }
          },
          onFavoriteToggle: () {
            _fetchCards(); // Refresh list immediately on heart tap
          },
        ),
      ),
    );
  }

  Widget _buildNoCardsPlaceholder(String message) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        message,
        style: TextStyle(
          color: Colors.white.withOpacity(0.8),
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.credit_card_off,
            color: Colors.white.withOpacity(0.8),
            size: 72,
          ),
          SizedBox(height: 16),
          Text(
            S.of(context).noLoyaltyCardsToDisplay,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            S.of(context).addYourFirstCardHint,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}