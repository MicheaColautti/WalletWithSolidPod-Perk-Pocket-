import 'package:flutter/material.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:hive/hive.dart';
import 'package:geolocator/geolocator.dart';
import 'package:perk_pocket/generated/l10n.dart';

class LoyaltyCardController {
  Box<LoyaltyCard>? _cardBox;

  Future<void> openBox() async {
    if (!Hive.isBoxOpen('cards')) {
      _cardBox = await Hive.openBox<LoyaltyCard>(
        'cards',
      ); // Open the box asynchronously
    } else {
      _cardBox = Hive.box<LoyaltyCard>('cards'); // Use existing open box
    }
  }

  Future<void> addLoyaltyCard(LoyaltyCard card) async {
    await openBox(); // Ensure the box is open
    await _cardBox!.add(card);
  }

  Future<List<LoyaltyCard>> getLoyaltyCards() async {
    await openBox(); // Ensure the box is open
    return _cardBox!.values.toList();
  }

  Future<void> updateLoyaltyCard(LoyaltyCard updatedCard) async {
    await openBox();
    final key = _cardBox!.keys.firstWhere(
      (k) => _cardBox!.get(k)!.id == updatedCard.id,
      orElse: () => null,
    );

    if (key != null) {
      await _cardBox!.put(key, updatedCard);
    }
  }

  Future<void> deleteLoyaltyCard(int cardId) async {
    await openBox(); // make sure Hive Box is open
    final keyToDelete = _cardBox!.keys.firstWhere(
      (key) => _cardBox!.get(key)!.id == cardId, // make sure cardId is int
      orElse: () => -1, // if not find return -1
    );

    if (keyToDelete != -1) {
      await _cardBox!.delete(keyToDelete); // delete
    }
  }

  Future<bool> updateCardCoordinates(
    BuildContext context,
    LoyaltyCard card,
  ) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      //serivce disabled
      showErrorDialog(
        context,
        S.of(context).error,
        S.of(context).locationServiceDisabled,
      );

      return false;
    }

    // Permission request
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Pemission denied
        showErrorDialog(
          context,
          S.of(context).error,
          S.of(context).locationPermissionDenied,
        );
        return false;
      }
    }

    Position position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    //Value on Hive and Card is string, combine
    String coordinates = '${position.latitude},${position.longitude}';

    card.lastUsedAt = coordinates;
    await card.save();
    return true;
  }

  Future<void> showErrorDialog(
    BuildContext context,
    String title,
    String message,
  ) async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
