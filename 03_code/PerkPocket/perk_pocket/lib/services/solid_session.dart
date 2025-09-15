// solid_session.dart
class SolidSession {
  static String? accessToken;
  static String? webId;

  static String? get podBase {
    if (webId == null) return null;
    final uri = Uri.parse(webId!);
    return webId!.replaceFirst(uri.path, '/');
  }
}
