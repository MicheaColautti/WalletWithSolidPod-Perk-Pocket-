import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:perk_pocket/Pages/home.dart';
import 'package:perk_pocket/controllers/card_controller.dart';
import 'package:http/http.dart' as http;
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:solidpod/solidpod.dart'; // Import this for readPod

String convertCardToTurtle(LoyaltyCard card) {
  return '''
@prefix : <#>.
@prefix schema: <http://schema.org/>.
@prefix ex: <http://example.org/loyalty#>.
@prefix xsd: <http://www.w3.org/2001/XMLSchema#>.

:thisCard a schema:ProgramMembership;
  schema:name "${card.name.replaceAll('"', '\\"')}";
  schema:member "${card.cardHolder.replaceAll('"', '\\"')}";
  schema:membershipNumber "${card.notes.replaceAll('"', '\\"')}";
  schema:description "${card.description.replaceAll('"', '\\"')}";
  schema:startDate "${card.regDate.toIso8601String()}"^^xsd:dateTime;
  schema:endDate "${card.expireDate.toIso8601String()}"^^xsd:dateTime;
  ex:id ${card.id};
  ex:cardDescription "${card.cardDescription.replaceAll('"', '\\"')}";
  ex:barCodeContent "${card.barCodeContent.replaceAll('"', '\\"')}";
  ex:qrCodeContent "${card.qrCodeContent.replaceAll('"', '\\"')}";
  ex:lastUsedAt "${card.lastUsedAt.replaceAll('"', '\\"')}";
  ex:cardColor ${card.cardColor}
.  # ← ends cleanly with a period, no semicolon before it!
''';
}

LoyaltyCard parseTurtleToCard(String turtleContent) {
  // Helpers
  String extractStringField(String field, String content) {
    final regex = RegExp('$field\\s+"(.*?)"', dotAll: true);
    final match = regex.firstMatch(content);
    return match?.group(1) ?? '';
  }

  String extractDateField(String field, String content) {
    final regex = RegExp('$field\\s+"(.*?)"\\^\\^xsd:dateTime', dotAll: true);
    final match = regex.firstMatch(content);
    return match?.group(1) ?? '';
  }

  String extractIntField(String field, String content) {
    final regex = RegExp('$field\\s+(\\d+)', dotAll: true);
    final match = regex.firstMatch(content);
    return match?.group(1) ?? '0';
  }

  int extractCardColor(String field, String content) {
    final regex = RegExp('$field\\s+(\\d+)', dotAll: true);
    final match = regex.firstMatch(content);
    return int.tryParse(match?.group(1) ?? '0') ?? 0;
  }

  return LoyaltyCard(
    int.tryParse(extractIntField('ex:id', turtleContent)) ?? 0,
    extractStringField('schema:name', turtleContent),
    extractStringField('schema:member', turtleContent),
    extractStringField('ex:cardDescription', turtleContent),
    DateTime.tryParse(extractDateField('schema:startDate', turtleContent)) ??
        DateTime.now(),
    DateTime.tryParse(extractDateField('schema:endDate', turtleContent)) ??
        DateTime.now(),
    extractStringField('ex:barCodeContent', turtleContent),
    extractStringField('ex:qrCodeContent', turtleContent),
    extractStringField('schema:description', turtleContent),
    extractStringField('schema:membershipNumber', turtleContent),
    false, // favourite
    "", // frontImgPath
    "", // backImgPath
    extractCardColor('ex:cardColor', turtleContent),
    extractStringField('ex:lastUsedAt', turtleContent),
    false, // isShared
    false, // neverExpires
    "", // podFileName
  );
}

Future<void> syncCardsFromPod(
  String webId,
  String accessToken,
  LoyaltyCardController cardController,
  BuildContext context,
) async {
  final podBaseUrl = webId.split('/profile')[0];
  final folderPath = 'perk_pocket/data/perk-pocket/';
  final folderUrl = '$podBaseUrl/$folderPath';

  print('🔵 Starting syncCardsFromPod...');
  print('🔵 Folder path to check: $folderPath');

  await cardController.openBox();

  String? folderContent;
  try {
    folderContent = await readPod(folderPath, context, const HomePage());
    print('📜 Folder contents:\n$folderContent');
  } catch (e) {
    print('❌ Failed to read folder: $e');
    return;
  }

  if (folderContent == null || folderContent.isEmpty) {
    print('⚠️ Folder is empty.');
    return;
  }

  final rawCardFiles = extractTtlFileNames(folderContent);
  final cardFiles = rawCardFiles.toSet().toList(); // remove duplicates
  print('📦 Found unique card files: $cardFiles');

  if (cardFiles.isEmpty) {
    print('⚠️ No cards found to sync.');
    return;
  }

  // 🔥 Optimization: Load existing card IDs once and use Set for O(1) lookup
  final existingCards = await cardController.getLoyaltyCards();
  final existingIds = existingCards.map((c) => c.id).toSet();

  for (final fileName in cardFiles) {
    try {
      final fileContent = await readPod(
        '$folderPath$fileName',
        context,
        const HomePage(),
      );
      print('⬇️ Downloaded card file: $fileName');
      print('📜 Card file content:\n$fileContent');

      final card = parseTurtleToCard(fileContent);

      if (!existingIds.contains(card.id)) {
        await cardController.addLoyaltyCard(card);
        print('🆕 Added card locally: ${card.name}');
      } else {
        print('⚠️ Card already exists locally: ${card.name}');
      }
    } catch (e) {
      print('❌ Failed to read card file $fileName: $e');
    }
  }

  print('✅ Finished syncing cards from Solid Pod!');
}

// Helper to extract file names
List<String> extractTtlFileNames(String turtleContent) {
  final regex = RegExp(r'<([^>]+\.ttl)>');
  final matches = regex.allMatches(turtleContent);
  return matches
      .map((m) => m.group(1) ?? '')
      .where((s) => s.isNotEmpty)
      .toList();
}

void showLoadingDialog(BuildContext context, String message) {
  showDialog(
    barrierDismissible: false, // user cannot close it manually
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 20),
            Expanded(child: Text(message)),
          ],
        ),
      );
    },
  );
}
