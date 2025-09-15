import 'package:flutter/material.dart';
import 'package:perk_pocket/main.dart';
import 'package:perk_pocket/generated/l10n.dart';
import 'package:solidpod/src/solid/utils/authdata_manager.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          S.of(context).settings,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF59C173), Color(0xFFa17fe0), Color(0xFF5D26C1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      offset: Offset(0, 4),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: ListView(
                  children: [
                    // 🔵 Solid Account Info
                    _buildSectionHeader(S.of(context).accountSettings),
                    FutureBuilder<String?>(
                      future: AuthDataManager.getWebId(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        final webId = snapshot.data;
                        if (webId == null) {
                          return ListTile(
                            title: Text(S.of(context).notConnected),
                            subtitle: Text(S.of(context).noSolidAccountLinked),
                            leading: const Icon(Icons.cloud_off),
                          );
                        }
                        final solidServer = Uri.parse(webId).origin;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              title: Text(S.of(context).webId),
                              subtitle: Text(webId),
                              leading: const Icon(Icons.person_outline),
                            ),
                            ListTile(
                              title: Text(S.of(context).server),
                              subtitle: Text(solidServer),
                              leading: const Icon(Icons.cloud_done_outlined),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 20),

                    // 🌎 Language settings
                    _buildSectionHeader(S.of(context).otherSettings),
                    ListTile(
                      onTap: () {
                        _showLanguageDialog(context);
                      },
                      title: Text(S.of(context).languageOptions),
                      leading: const Icon(Icons.language),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),

                    // 📱 App info
                    _buildSectionHeader(S.of(context).appTitle),
                    ListTile(
                      title: Text(S.of(context).version),
                      subtitle: const Text("1.0.0"),
                      leading: const Icon(Icons.info_outline),
                    ),

                    // ❓ Help & Support
                    _buildSectionHeader(S.of(context).helpAndSupport),
                    ListTile(
                      title: Text(S.of(context).about),
                      leading: const Icon(Icons.help_outline),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        showAboutDialog(
                          context: context,
                          applicationName: S.of(context).appTitle,
                          applicationVersion: "${S.of(context).version} 1.0.0",
                          applicationIcon: const Icon(Icons.wallet),
                          applicationLegalese: "© 2025 ${S.of(context).appTitle}",
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(S.of(context).languageOptions),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption(context, "English", 'en'),
            _buildLanguageOption(context, "Italiano", 'it'),
            _buildLanguageOption(context, "Français", 'fr'),
            _buildLanguageOption(context, "Español", 'es'),
            _buildLanguageOption(context, "Deutsch", 'de'),
            _buildLanguageOption(context, "Português", 'pt'),
            _buildLanguageOption(context, "Bosnian", 'bs')
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(BuildContext context, String label, String code) {
    return ListTile(
      title: Text(label),
      onTap: () {
        MyApp.setLocale(context, Locale(code));
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).languageChanged)),
        );
      },
    );
  }
}
