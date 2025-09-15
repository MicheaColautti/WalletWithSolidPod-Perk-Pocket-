import 'package:perk_pocket/Pages/mini_card_container.dart';
import 'package:perk_pocket/controllers/card_controller.dart';
import 'package:flutter/material.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/Pages/card_detail.dart';
import 'package:perk_pocket/generated/l10n.dart';
import 'package:perk_pocket/Pages/scan_shared_card.dart';
import 'dart:convert';
import 'package:perk_pocket/Pages/customize_shared_loyalty_card.dart';

class DisplayAll extends StatefulWidget {
  const DisplayAll({Key? key}) : super(key: key);

  @override
  State<DisplayAll> createState() => _DisplayAllState();
}

class _DisplayAllState extends State<DisplayAll> {
  final LoyaltyCardController _controller = LoyaltyCardController();
  late Future<List<LoyaltyCard>> _futureCards;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _futureCards = _controller.getLoyaltyCards();
  }

  void _fetchCards() {
    setState(() {
      _futureCards = _controller.getLoyaltyCards();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: appBar(context),
      // Wrap the body in a gradient background container
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF59C173), Color(0xFFa17fe0), Color(0xFF5D26C1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        // Use a SafeArea to avoid widgets overlapping system UI
        child: SafeArea(child: appBody()),
      ),
    );
  }

  AppBar appBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(
        S.of(context).allYourCards,
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold,
          color: Colors.white,),
      ),
      centerTitle: true,
      actions: [
        // Only QR code scanner in display_all, no add button
        IconButton(
          icon: const Icon(
            Icons.qr_code_scanner,
            color: Color.fromARGB(221, 255, 255, 255),
          ),
          onPressed: () async {
            final scannedData = await Navigator.push<String>(
              context,
              MaterialPageRoute(
                builder: (_) => ScanSharedCard(returnScanResult: true),
              ),
            );

            if (scannedData != null && scannedData.startsWith('WALLET_CODE')) {
              final jsonString = scannedData.replaceFirst('WALLET_CODE', '');
              try {
                final Map<String, dynamic> cardData = Map<String, dynamic>.from(
                  jsonDecode(jsonString),
                );

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CustomizeSharedLoyaltyCard(
                      sharedData: cardData,
                    ),
                  ),
                ).then((_) => _fetchCards());
              } catch (e) {
                debugPrint(S.of(context).invalidQRCode);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(S.of(context).invalidQRCode)),
                );
              }
            } else if (scannedData != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).notSharedCardQRCode)),
              );
            }
          },
        )
      ],
    );
  }

  Widget searchBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: S.of(context).searchCards,
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onChanged: (value) {
          setState(() {
            _searchQuery = value.toLowerCase();
          });
        },
      ),
    );
  }

  Widget appBody() {
    return Column(
      children: [
        searchBox(),
        Expanded(
          child: FutureBuilder<List<LoyaltyCard>>(
            future: _futureCards,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(child: Text(S.of(context).noLoyaltyCardsFound, style: TextStyle(color: Colors.white)));
              }

              final allCards = snapshot.data!;
              final filteredCards = allCards.where((card) {
                final nameMatch = card.name.toLowerCase().contains(_searchQuery);
                final holderMatch =
                    card.cardHolder.toLowerCase().contains(_searchQuery);
                return nameMatch || holderMatch;
              }).toList();

              if (filteredCards.isEmpty) {
                return Center(child: Text(S.of(context).noResultsFound, style: TextStyle(color: Colors.white)));
              }

              return Padding(
                padding: const EdgeInsets.all(10.0),
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 3 / 2,
                  ),
                  itemCount: filteredCards.length,
                  itemBuilder: (context, index) {
                    final card = filteredCards[index];
                    return MiniCardContainer(
                      loyaltyCard: card,
                      onTap: () async {
                        final shouldRefresh = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LoyaltyCardDetail(card: card),
                          ),
                        );

                        if (shouldRefresh == true) {
                          _fetchCards(); // force refresh after editing
                        }
                      },
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}