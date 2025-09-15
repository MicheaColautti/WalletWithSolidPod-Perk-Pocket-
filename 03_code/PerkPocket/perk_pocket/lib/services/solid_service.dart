import 'package:http/http.dart' as http;
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'dart:math';
import 'package:jose/jose.dart'; // Add this to your pubspec.yaml

class SolidService {
  static Future<String> getPodRoot(String webId) async {
    final uri = Uri.parse(webId);
    final baseUri = Uri(
      scheme: uri.scheme,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      pathSegments: [], // <- clears the `/profile/card`
    );
    return baseUri.toString();
  }

  static Future<void> createPerkPocketFolder(
    String baseUrl,
    String accessToken,
  ) async {
    final folderUrl = '$baseUrl/perk-pocket/';
    final response = await http.put(
      Uri.parse(folderUrl),
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'text/turtle',
        'Link': '<http://www.w3.org/ns/ldp#BasicContainer>; rel="type"',
        'Slug': 'perk-pocket',
      },
      body: '''
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix ldp: <http://www.w3.org/ns/ldp#> .

<> a ldp:BasicContainer, ldp:Container ;
   dcterms:title "Perk Pocket Storage" .
''',
    );

    if (response.statusCode == 409) {
      print('📁 Folder already exists.');
    } else if (response.statusCode == 201 || response.statusCode == 200) {
      print('✅ Folder created at $folderUrl');
    } else {
      print('❌ Failed to create folder: ${response.statusCode}');
    }
  }

  static Future<void> uploadCard(
    String ttl,
    String accessToken,
    String filename,
    String podBase,
  ) async {
    final resourceUrl = '$podBase/perk-pocket/$filename.ttl';

    // 🔐 Generate DPoP proof

    final response = await http.put(
      Uri.parse(resourceUrl),
      headers: {
        'Authorization': 'Bearer $accessToken', // ✅ Remove DPoP
        'Content-Type': 'text/turtle',
      },
      body: ttl,
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      print('❌ Upload failed: ${response.statusCode} ${response.body}');
      throw Exception('Upload failed: ${response.statusCode}');
    } else {
      print('✅ Uploaded $filename.ttl');
    }
  }
}
