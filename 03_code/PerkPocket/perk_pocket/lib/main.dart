// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/Pages/home.dart';
import 'package:perk_pocket/generated/l10n.dart';
import 'package:solidpod/solidpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(LoyaltyCardAdapter());

  if (!Hive.isBoxOpen('cards')) {
    await Hive.openBox<LoyaltyCard>('cards');
  }

  runApp(const MyApp());
}

/// ROOT WIDGET THAT HOLDS THE LOCALE
class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  static void setLocale(BuildContext ctx, Locale newLocale) {
    final state = ctx.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;

  void setLocale(Locale l) => setState(() => _locale = l);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perk Pocket',
      locale: _locale,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF7F50)),
      ),

      home: Theme(
        data: Theme.of(context).copyWith(
          cardColor: const Color(0xFFF7F5FA),

          // soft lavender/off-white tone
        ),

        child: SolidLogin(
          required: false,
          webID: 'https://solidcommunity.net',
          title: 'Welcome to PerkPocket Login!',
          logo: const AssetImage('assets/logo.jpeg'),
          image: const AssetImage('assets/login.png'),
          loginButtonStyle: const LoginButtonStyle(
            background: Color(0xFF6A1B9A), // deep purple
            foreground: Colors.white,
          ),
          continueButtonStyle: const ContinueButtonStyle(
            background: Color(0xFF4CAF50), // green
            foreground: Colors.white,
            text: 'Skip login',
          ),
          registerButtonStyle: const RegisterButtonStyle(
            background: Color(0xFF8E24AA), // vibrant magenta
            foreground: Colors.white,
            text: 'Get a Pod',
          ),
          infoButtonStyle: const InfoButtonStyle(
            background: Color(0xFF5F8599), // your custom color
            foreground: Colors.white, // text color for contrast
          ),
          child: const HomePage(),
        ),
      ),
    );
  }
}
