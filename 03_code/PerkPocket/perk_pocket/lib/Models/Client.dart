import 'package:openid_client/openid_client_io.dart';

const String solidIssuer = 'https://solidcommunity.net';
const String clientId = 'YOUR_CLIENT_ID';
const String redirectUrl = 'YOUR_REDIRECT_URI';

Future<void> signInWithSolid() async {
  // Scopri l'issuer di Solid
  var issuer = await Issuer.discover(Uri.parse(solidIssuer));
  var client = Client(issuer, clientId);

  // Imposta l'autenticazione richiedendo le scope necessarie
  var authenticator = Authenticator(
    client,
    scopes: ['openid', 'profile', 'webid'],
    redirectUri: Uri.parse(redirectUrl),
  );

  // Avvia il flusso di autenticazione
  var credential = await authenticator.authorize();
  var token = await credential.getTokenResponse();

  print('Access token: ${token.accessToken}');
  // Ora puoi salvare l'accessToken in modo sicuro e usarlo per le chiamate successive
}
