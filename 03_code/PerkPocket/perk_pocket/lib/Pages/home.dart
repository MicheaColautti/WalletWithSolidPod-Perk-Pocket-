import 'package:perk_pocket/Pages/display_all.dart';
import 'package:perk_pocket/Pages/display_some.dart';
import 'package:perk_pocket/Pages/settings.dart';
import 'package:flutter/material.dart';
import 'package:perk_pocket/controllers/card_controller.dart';
import 'package:perk_pocket/utils/turtle_converter.dart';
import 'package:solidpod/src/solid/utils/authdata_manager.dart';

//Create a Pages folder, every page in the app should be in a dart file of his own

//shortcut: stl for stateless widgets
//stf for stateful widgets

//Using stateful instead of stateless, so we can dynamically display
//other pages inside, changing which one get viewed runtime
class HomePage extends StatefulWidget {
  //useful to have a message when updating, creating or deleting a card
  final String? snackbarMessage;

  const HomePage({Key? key, this.snackbarMessage}) : super(key: key);

  @override
  State<HomePage> createState() => _HomeState();
}

//For a stateful widget we need a State, this class
//contains informations about which page the user selected
//and contains the pages
class _HomeState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    _syncCardsFromSolidPod(); // Start syncing after HomePage loads
  }

  Future<void> _syncCardsFromSolidPod() async {
    final cardController = LoyaltyCardController();
    await cardController.openBox();

    final accessToken = await AuthDataManager.getAccessToken() ?? '';
    final webId = await AuthDataManager.getWebId() ?? '';

    if (accessToken.isEmpty || webId.isEmpty) {
      print('❌ Not logged in via AuthDataManager.');
      return;
    }

    print('🔵 Starting syncCardsFromPod from HomePage...');
    await syncCardsFromPod(webId, accessToken, cardController, context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Synced your cards from Solid Pod!')),
      );
    });
  }

  int _selectedIndex = 0;
  // Removed add card from nav bar, only 3 items: home, all cards, settings
  final List<Widget> pages = [DisplaySome(), DisplayAll(), SettingsPage()];

  //flag to see if the snackbar was already displayed
  bool _hasShownSnackbar = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    //we need to display the snackbar in this page, and not in the scaffold of other pages
    //that gets destroyed
    //since this method is called at every click on the bottom bar, we need to make sure it
    //gets called only after an update on a card
    if (!_hasShownSnackbar && widget.snackbarMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(widget.snackbarMessage!)));
      });

      _hasShownSnackbar =
          true; //Doesn't show the snackBar if it has been shown already
    }
  }

  //What to do when the user taps on an icon
  void _onItemTapped(int index) {
    setState(() {
      // Change the selected index
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    print("🟢 HomePage loaded after login!");
    return Scaffold(
      //In the body we only display the current page
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: "",
          ),
          // Now settings is the third item instead of add
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ""),
        ],
      ),
    );
  }
}
