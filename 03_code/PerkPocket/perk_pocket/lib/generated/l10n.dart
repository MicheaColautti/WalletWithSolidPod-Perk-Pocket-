// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Account Settings`
  String get accountSettings {
    return Intl.message(
      'Account Settings',
      name: 'accountSettings',
      desc: '',
      args: [],
    );
  }

  /// `Language Options`
  String get languageOptions {
    return Intl.message(
      'Language Options',
      name: 'languageOptions',
      desc: '',
      args: [],
    );
  }

  /// `Other Settings`
  String get otherSettings {
    return Intl.message(
      'Other Settings',
      name: 'otherSettings',
      desc: '',
      args: [],
    );
  }

  /// `Language changed successfully`
  String get languageChanged {
    return Intl.message(
      'Language changed successfully',
      name: 'languageChanged',
      desc: '',
      args: [],
    );
  }

  /// `All your cards`
  String get allYourCards {
    return Intl.message(
      'All your cards',
      name: 'allYourCards',
      desc: '',
      args: [],
    );
  }

  /// `No loyalty cards found.`
  String get noLoyaltyCardsFound {
    return Intl.message(
      'No loyalty cards found.',
      name: 'noLoyaltyCardsFound',
      desc: '',
      args: [],
    );
  }

  /// `LoyaltyCard Deleted Successfully!`
  String get loyaltyCardDeleted {
    return Intl.message(
      'LoyaltyCard Deleted Successfully!',
      name: 'loyaltyCardDeleted',
      desc: '',
      args: [],
    );
  }

  /// `Perk Pocket`
  String get appTitle {
    return Intl.message(
      'Perk Pocket',
      name: 'appTitle',
      desc: '',
      args: [],
    );
  }

  /// `No favorites yet`
  String get noFavoritesYet {
    return Intl.message(
      'No favorites yet',
      name: 'noFavoritesYet',
      desc: '',
      args: [],
    );
  }

  /// `No location-based cards yet`
  String get noLocationBasedCardsYet {
    return Intl.message(
      'No location-based cards yet',
      name: 'noLocationBasedCardsYet',
      desc: '',
      args: [],
    );
  }

  /// `No loyalty cards to display.`
  String get noLoyaltyCardsToDisplay {
    return Intl.message(
      'No loyalty cards to display.',
      name: 'noLoyaltyCardsToDisplay',
      desc: '',
      args: [],
    );
  }

  /// `Add your first card by tapping the \n"Scan Card" or "+" button!`
  String get addYourFirstCardHint {
    return Intl.message(
      'Add your first card by tapping the \n"Scan Card" or "+" button!',
      name: 'addYourFirstCardHint',
      desc: '',
      args: [],
    );
  }

  /// `LoyaltyCard Deleted Successfully!`
  String get loyaltyCardDeletedSuccessfully {
    return Intl.message(
      'LoyaltyCard Deleted Successfully!',
      name: 'loyaltyCardDeletedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Scan a Barcode or QR Code`
  String get scanBarcodeTitle {
    return Intl.message(
      'Scan a Barcode or QR Code',
      name: 'scanBarcodeTitle',
      desc: '',
      args: [],
    );
  }

  /// `Scanned Code`
  String get scannedCode {
    return Intl.message(
      'Scanned Code',
      name: 'scannedCode',
      desc: '',
      args: [],
    );
  }

  /// `Pick LoyaltyCard Color`
  String get pickLoyaltyCardColor {
    return Intl.message(
      'Pick LoyaltyCard Color',
      name: 'pickLoyaltyCardColor',
      desc: '',
      args: [],
    );
  }

  /// `Card updated successfully!`
  String get cardUpdatedSuccessfully {
    return Intl.message(
      'Card updated successfully!',
      name: 'cardUpdatedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Card saved successfully!`
  String get cardSavedSuccessfully {
    return Intl.message(
      'Card saved successfully!',
      name: 'cardSavedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Customize Card:`
  String get customizeCard {
    return Intl.message(
      'Customize Card:',
      name: 'customizeCard',
      desc: '',
      args: [],
    );
  }

  /// `LoyaltyCard Name`
  String get loyaltyCardName {
    return Intl.message(
      'LoyaltyCard Name',
      name: 'loyaltyCardName',
      desc: '',
      args: [],
    );
  }

  /// `Enter LoyaltyCard Name`
  String get enterLoyaltyCardName {
    return Intl.message(
      'Enter LoyaltyCard Name',
      name: 'enterLoyaltyCardName',
      desc: '',
      args: [],
    );
  }

  /// `LoyaltyCard Holder`
  String get loyaltyCardHolder {
    return Intl.message(
      'LoyaltyCard Holder',
      name: 'loyaltyCardHolder',
      desc: '',
      args: [],
    );
  }

  /// `Enter LoyaltyCard Holder`
  String get enterLoyaltyCardHolder {
    return Intl.message(
      'Enter LoyaltyCard Holder',
      name: 'enterLoyaltyCardHolder',
      desc: '',
      args: [],
    );
  }

  /// `LoyaltyCard Description`
  String get loyaltyCardDescription {
    return Intl.message(
      'LoyaltyCard Description',
      name: 'loyaltyCardDescription',
      desc: '',
      args: [],
    );
  }

  /// `Select Registration Date`
  String get selectRegistrationDate {
    return Intl.message(
      'Select Registration Date',
      name: 'selectRegistrationDate',
      desc: '',
      args: [],
    );
  }

  /// `Registration Date`
  String get registrationDate {
    return Intl.message(
      'Registration Date',
      name: 'registrationDate',
      desc: '',
      args: [],
    );
  }

  /// `Select Expiration Date`
  String get selectExpirationDate {
    return Intl.message(
      'Select Expiration Date',
      name: 'selectExpirationDate',
      desc: '',
      args: [],
    );
  }

  /// `Expiration Date`
  String get expirationDate {
    return Intl.message(
      'Expiration Date',
      name: 'expirationDate',
      desc: '',
      args: [],
    );
  }

  /// `Notes`
  String get notes {
    return Intl.message(
      'Notes',
      name: 'notes',
      desc: '',
      args: [],
    );
  }

  /// `Favorite`
  String get favorite {
    return Intl.message(
      'Favorite',
      name: 'favorite',
      desc: '',
      args: [],
    );
  }

  /// `Pick Front Image`
  String get pickFrontImage {
    return Intl.message(
      'Pick Front Image',
      name: 'pickFrontImage',
      desc: '',
      args: [],
    );
  }

  /// `Front Image Selected`
  String get frontImageSelected {
    return Intl.message(
      'Front Image Selected',
      name: 'frontImageSelected',
      desc: '',
      args: [],
    );
  }

  /// `Pick Back Image`
  String get pickBackImage {
    return Intl.message(
      'Pick Back Image',
      name: 'pickBackImage',
      desc: '',
      args: [],
    );
  }

  /// `Back Image Selected`
  String get backImageSelected {
    return Intl.message(
      'Back Image Selected',
      name: 'backImageSelected',
      desc: '',
      args: [],
    );
  }

  /// `Color Selected`
  String get colorSelected {
    return Intl.message(
      'Color Selected',
      name: 'colorSelected',
      desc: '',
      args: [],
    );
  }

  /// `Save LoyaltyCard Details`
  String get saveLoyaltyCardDetails {
    return Intl.message(
      'Save LoyaltyCard Details',
      name: 'saveLoyaltyCardDetails',
      desc: '',
      args: [],
    );
  }

  /// `Card Name`
  String get cardName {
    return Intl.message(
      'Card Name',
      name: 'cardName',
      desc: '',
      args: [],
    );
  }

  /// `Card Holder`
  String get cardHolder {
    return Intl.message(
      'Card Holder',
      name: 'cardHolder',
      desc: '',
      args: [],
    );
  }

  /// `Delete`
  String get delete {
    return Intl.message(
      'Delete',
      name: 'delete',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message(
      'Name',
      name: 'name',
      desc: '',
      args: [],
    );
  }

  /// `Holder`
  String get holder {
    return Intl.message(
      'Holder',
      name: 'holder',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get description {
    return Intl.message(
      'Description',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `Barcode`
  String get barcode {
    return Intl.message(
      'Barcode',
      name: 'barcode',
      desc: '',
      args: [],
    );
  }

  /// `QR Code`
  String get qrCode {
    return Intl.message(
      'QR Code',
      name: 'qrCode',
      desc: '',
      args: [],
    );
  }

  /// `Registered`
  String get registered {
    return Intl.message(
      'Registered',
      name: 'registered',
      desc: '',
      args: [],
    );
  }

  /// `Expires`
  String get expires {
    return Intl.message(
      'Expires',
      name: 'expires',
      desc: '',
      args: [],
    );
  }

  /// `Front Image`
  String get frontImage {
    return Intl.message(
      'Front Image',
      name: 'frontImage',
      desc: '',
      args: [],
    );
  }

  /// `Back Image`
  String get backImage {
    return Intl.message(
      'Back Image',
      name: 'backImage',
      desc: '',
      args: [],
    );
  }

  /// `LoyaltyCard Detail`
  String get loyaltyCardDetail {
    return Intl.message(
      'LoyaltyCard Detail',
      name: 'loyaltyCardDetail',
      desc: '',
      args: [],
    );
  }

  /// `Edit Card`
  String get editCard {
    return Intl.message(
      'Edit Card',
      name: 'editCard',
      desc: '',
      args: [],
    );
  }

  /// `User Info`
  String get userInfo {
    return Intl.message(
      'User Info',
      name: 'userInfo',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `WebID`
  String get webId {
    return Intl.message(
      'WebID',
      name: 'webId',
      desc: 'Label for WebID field',
      args: [],
    );
  }

  /// `Save Profile`
  String get saveProfile {
    return Intl.message(
      'Save Profile',
      name: 'saveProfile',
      desc: '',
      args: [],
    );
  }

  /// `Profile saved!`
  String get profileSaved {
    return Intl.message(
      'Profile saved!',
      name: 'profileSaved',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete this card?`
  String get confirmDelete {
    return Intl.message(
      'Are you sure you want to delete this card?',
      name: 'confirmDelete',
      desc: '',
      args: [],
    );
  }

  /// `Search cards...(based on Name or Holder)`
  String get searchCards {
    return Intl.message(
      'Search cards...(based on Name or Holder)',
      name: 'searchCards',
      desc: '',
      args: [],
    );
  }

  /// `No matching cards found.`
  String get noResultsFound {
    return Intl.message(
      'No matching cards found.',
      name: 'noResultsFound',
      desc: '',
      args: [],
    );
  }

  /// `Add Barcode`
  String get addBarcode {
    return Intl.message(
      'Add Barcode',
      name: 'addBarcode',
      desc: '',
      args: [],
    );
  }

  /// `Add QR Code`
  String get addQrCode {
    return Intl.message(
      'Add QR Code',
      name: 'addQrCode',
      desc: '',
      args: [],
    );
  }

  /// `Fullscreen View`
  String get fullscreenView {
    return Intl.message(
      'Fullscreen View',
      name: 'fullscreenView',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get error {
    return Intl.message(
      'Error',
      name: 'error',
      desc: '',
      args: [],
    );
  }

  /// `Location service is disabled! Enable it in your system settings.`
  String get locationServiceDisabled {
    return Intl.message(
      'Location service is disabled! Enable it in your system settings.',
      name: 'locationServiceDisabled',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient permissions, please change them in Settings > Privacy > Location.`
  String get locationPermissionDenied {
    return Intl.message(
      'Insufficient permissions, please change them in Settings > Privacy > Location.',
      name: 'locationPermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `Error retrieving location data`
  String get locationDataFetchError {
    return Intl.message(
      'Error retrieving location data',
      name: 'locationDataFetchError',
      desc: '',
      args: [],
    );
  }

  /// `Expired`
  String get expired {
    return Intl.message(
      'Expired',
      name: 'expired',
      desc: '',
      args: [],
    );
  }

  /// `Expiring Soon`
  String get expiringSoon {
    return Intl.message(
      'Expiring Soon',
      name: 'expiringSoon',
      desc: '',
      args: [],
    );
  }

  /// `Card hsas expired`
  String get cardHasExpired {
    return Intl.message(
      'Card hsas expired',
      name: 'cardHasExpired',
      desc: '',
      args: [],
    );
  }

  /// `Card expiring soon`
  String get cardExpiringSoon {
    return Intl.message(
      'Card expiring soon',
      name: 'cardExpiringSoon',
      desc: '',
      args: [],
    );
  }

  /// `Update Expiry`
  String get updateExpiry {
    return Intl.message(
      'Update Expiry',
      name: 'updateExpiry',
      desc: '',
      args: [],
    );
  }

  /// `share`
  String get share {
    return Intl.message(
      'share',
      name: 'share',
      desc: '',
      args: [],
    );
  }

  /// `Share via QR code`
  String get shareViaQR {
    return Intl.message(
      'Share via QR code',
      name: 'shareViaQR',
      desc: '',
      args: [],
    );
  }

  /// `Scan Shared QR`
  String get scanSharedQR {
    return Intl.message(
      'Scan Shared QR',
      name: 'scanSharedQR',
      desc: '',
      args: [],
    );
  }

  /// `Invalid QR code data.`
  String get invalidQRCode {
    return Intl.message(
      'Invalid QR code data.',
      name: 'invalidQRCode',
      desc: '',
      args: [],
    );
  }

  /// `This is not a shared card QR code.`
  String get notSharedCardQRCode {
    return Intl.message(
      'This is not a shared card QR code.',
      name: 'notSharedCardQRCode',
      desc: '',
      args: [],
    );
  }

  /// `Customize Shared Card`
  String get customizeSharedCard {
    return Intl.message(
      'Customize Shared Card',
      name: 'customizeSharedCard',
      desc: '',
      args: [],
    );
  }

  /// `Never expires`
  String get neverExpires {
    return Intl.message(
      'Never expires',
      name: 'neverExpires',
      desc: '',
      args: [],
    );
  }

  /// `Refresh Barcode`
  String get refreshBarcode {
    return Intl.message(
      'Refresh Barcode',
      name: 'refreshBarcode',
      desc: '',
      args: [],
    );
  }

  /// `Refresh QR Code`
  String get refreshQrCode {
    return Intl.message(
      'Refresh QR Code',
      name: 'refreshQrCode',
      desc: '',
      args: [],
    );
  }

  /// `Please select an expiration date`
  String get pleaseSelectExpirationDate {
    return Intl.message(
      'Please select an expiration date',
      name: 'pleaseSelectExpirationDate',
      desc: '',
      args: [],
    );
  }

  /// `Not connected`
  String get notConnected {
    return Intl.message(
      'Not connected',
      name: 'notConnected',
      desc: '',
      args: [],
    );
  }

  /// `No Solid account linked`
  String get noSolidAccountLinked {
    return Intl.message(
      'No Solid account linked',
      name: 'noSolidAccountLinked',
      desc: '',
      args: [],
    );
  }

  /// `Server`
  String get server {
    return Intl.message(
      'Server',
      name: 'server',
      desc: '',
      args: [],
    );
  }

  /// `Version`
  String get version {
    return Intl.message(
      'Version',
      name: 'version',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message(
      'About',
      name: 'about',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Login failed`
  String get loginFailed {
    return Intl.message(
      'Login failed',
      name: 'loginFailed',
      desc: '',
      args: [],
    );
  }

  /// `Login successful`
  String get loginSuccess {
    return Intl.message(
      'Login successful',
      name: 'loginSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Connection failed`
  String get connectionFailed {
    return Intl.message(
      'Connection failed',
      name: 'connectionFailed',
      desc: '',
      args: [],
    );
  }

  /// `Synced your cards from Solid Pod!`
  String get syncSuccess {
    return Intl.message(
      'Synced your cards from Solid Pod!',
      name: 'syncSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Failed to sync cards`
  String get syncFailed {
    return Intl.message(
      'Failed to sync cards',
      name: 'syncFailed',
      desc: '',
      args: [],
    );
  }

  /// `Upload failed`
  String get uploadFailed {
    return Intl.message(
      'Upload failed',
      name: 'uploadFailed',
      desc: '',
      args: [],
    );
  }

  /// `Download failed`
  String get downloadFailed {
    return Intl.message(
      'Download failed',
      name: 'downloadFailed',
      desc: '',
      args: [],
    );
  }

  /// `Network error`
  String get networkError {
    return Intl.message(
      'Network error',
      name: 'networkError',
      desc: '',
      args: [],
    );
  }

  /// `Help & Support`
  String get helpAndSupport {
    return Intl.message(
      'Help & Support',
      name: 'helpAndSupport',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'bs'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'it'),
      Locale.fromSubtags(languageCode: 'pt'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
