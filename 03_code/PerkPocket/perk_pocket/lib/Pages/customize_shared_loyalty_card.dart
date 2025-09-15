import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/controllers/card_controller.dart';
import 'package:perk_pocket/generated/l10n.dart';
import 'package:perk_pocket/Pages/home.dart';
import 'package:perk_pocket/Pages/card_container.dart';

class CustomizeSharedLoyaltyCard extends StatefulWidget {
  final Map<String, dynamic> sharedData;
  const CustomizeSharedLoyaltyCard({Key? key, required this.sharedData})
    : super(key: key);

  @override
  State<CustomizeSharedLoyaltyCard> createState() =>
      _CustomizeSharedLoyaltyCardState();
}

class _CustomizeSharedLoyaltyCardState
    extends State<CustomizeSharedLoyaltyCard> {
  final _formKey = GlobalKey<FormState>();
  final LoyaltyCardController _cardController = LoyaltyCardController();

  // ----------- Controller -----------
  final _nameController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _cardDescriptionController = TextEditingController();
  final _notesController = TextEditingController();
  final _barcodeController = TextEditingController();
  final _qrCodeController = TextEditingController();

  // ----------- State -----------
  DateTime? _regDate;
  DateTime? _expireDate; // resta null finché non scelta
  bool _neverExpires = false;
  bool _isFavorite = false;
  Color? _selectedColor;

  @override
  void initState() {
    super.initState();
    final d = widget.sharedData;
    _nameController.text = d['name'] ?? '';
    _cardHolderController.text = d['cardHolder'] ?? '';
    _cardDescriptionController.text = d['cardDescription'] ?? '';
    _notesController.text = d['notes'] ?? '';
    _barcodeController.text = d['barCodeContent'] ?? '';
    _qrCodeController.text = d['qrCodeContent'] ?? '';
    _regDate = DateTime.tryParse(d['regDate'] ?? '') ?? DateTime.now();
    _neverExpires = d['neverExpires'] ?? false;
    _expireDate =
        _neverExpires ? null : DateTime.tryParse(d['expireDate'] ?? '');
    _selectedColor =
        d['cardColor'] is int ? Color(d['cardColor']) : Colors.amberAccent;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _cardHolderController.dispose();
    _cardDescriptionController.dispose();
    _notesController.dispose();
    _barcodeController.dispose();
    _qrCodeController.dispose();
    super.dispose();
  }

  // ----------- Persistenza -----------
  Future<void> _saveSharedCard() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_neverExpires && _expireDate == null) {
      // Prevent saving if expiration date is required but not set
      return;
    }

    final effectiveExpireDate =
        _neverExpires
            ? DateTime(9999, 12, 31)
            : (_expireDate ?? DateTime(9999, 12, 31));

    final newCard = LoyaltyCard(
      DateTime.now().millisecondsSinceEpoch,
      _nameController.text,
      _cardHolderController.text,
      _cardDescriptionController.text,
      _regDate ?? DateTime.now(),
      effectiveExpireDate,
      _barcodeController.text,
      _qrCodeController.text,
      '',
      _notesController.text,
      _isFavorite,
      '',
      '',
      (_selectedColor ?? Colors.amberAccent).value,
      DateTime.now().toIso8601String(),
      true,
      _neverExpires,
      '',
    );

    await _cardController.addLoyaltyCard(newCard);
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (_) => false,
    );
  }

  // ----------- Helpers -----------
  Future<void> _pickDate(BuildContext context, bool isRegistration) async {
    if (isRegistration) {
      final picked = await showDatePicker(
        context: context,
        initialDate: _regDate ?? DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(9999),
      );
      if (picked != null) {
        setState(() {
          _regDate = picked;
          if (_expireDate != null && !_expireDate!.isAfter(picked)) {
            _expireDate = null;
          }
        });
      }
    } else {
      if (_regDate == null) return;
      final minDate = _regDate!.add(const Duration(days: 1));
      final picked = await showDatePicker(
        context: context,
        initialDate: _expireDate ?? minDate,
        firstDate: minDate,
        lastDate: DateTime(9999, 12, 31),
      );
      if (picked != null) setState(() => _expireDate = picked);
    }
  }

  void _openColorPicker() {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text(S.of(context).pickLoyaltyCardColor),
            content: Wrap(
              children: [for (final c in _palette) _colorOption(c)],
            ),
          ),
    );
  }

  static const _palette = [
    Colors.redAccent,
    Colors.orangeAccent,
    Colors.pinkAccent,
    Colors.blueAccent,
    Colors.cyanAccent,
    Colors.greenAccent,
    Colors.lightGreenAccent,
    Color(0xFF376700), // dark green
    Colors.lime,
    Colors.yellow,
    Colors.purpleAccent,
    Color(0xFF560564), // violet
  ];

  Widget _colorOption(Color color) => GestureDetector(
    onTap: () {
      setState(() => _selectedColor = color);
      Navigator.pop(context);
    },
    child: Container(
      margin: const EdgeInsets.all(5),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border:
            _selectedColor == color
                ? Border.all(width: 3, color: Colors.black)
                : null,
      ),
    ),
  );

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    bool required = false,
  }) => TextFormField(
    controller: controller,
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
    validator:
        required
            ? (v) =>
                v == null || v.isEmpty ? S.of(context).loyaltyCardName : null
            : null,
  );

  Widget _buildDateTile({required bool isRegistration}) {
    final date = isRegistration ? _regDate : _expireDate;
    final label =
        isRegistration
            ? S.of(context).registrationDate
            : S.of(context).expirationDate;
    final empty =
        isRegistration
            ? S.of(context).selectRegistrationDate
            : S.of(context).selectExpirationDate;

    return ListTile(
      title: Text(
        date == null
            ? empty
            : '$label: ${DateFormat('yyyy-MM-dd').format(date)}',
      ),
      leading: const Icon(Icons.calendar_today),
      onTap: () => _pickDate(context, isRegistration),
    );
  }

  Widget _buildCardPreview() {
    final previewCard = LoyaltyCard(
      0,
      _nameController.text.isEmpty
          ? S.of(context).cardName
          : _nameController.text,
      _cardHolderController.text.isEmpty
          ? S.of(context).cardHolder
          : _cardHolderController.text,
      _cardDescriptionController.text,
      _regDate ?? DateTime.now(),
      _neverExpires
          ? DateTime(9999, 12, 31)
          : (_expireDate ?? DateTime(9999, 12, 31)),
      _barcodeController.text,
      _qrCodeController.text,
      '',
      _notesController.text,
      _isFavorite,
      '',
      '',
      (_selectedColor ?? Colors.amberAccent).value,
      DateTime.now().toIso8601String(),
      true,
      _neverExpires,
      '',
    );

    return SizedBox(
      width: 370,
      height: 220,
      child: LoyaltyCardContainer(
        loyaltyCard: previewCard,
        disableExpiryStyle: _neverExpires || _expireDate == null,
        onTap: () {},
        onDelete: () {},
        onFavoriteToggle: () {},
      ),
    );
  }

  // ----------- UI -----------
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Header gradient
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: _SoftGradientClipper(),
              child: Container(
                height: size.height * 0.23,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF11998e), Color(0xFF38ef7d)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            top: size.height * 0.23,
            child: Container(color: Colors.white),
          ),
          Positioned(
            top: size.height * 0.08,
            left: 0,
            right: 0,
            child: Center(child: _buildCardPreview()),
          ),
          Positioned(
            top: size.height * 0.34,
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).customizeCard,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      controller: _nameController,
                      label: S.of(context).cardName,
                      required: true,
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(
                      controller: _cardHolderController,
                      label: S.of(context).cardHolder,
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(
                      controller: _cardDescriptionController,
                      label: S.of(context).loyaltyCardDescription,
                    ),
                    const SizedBox(height: 10),
                    _buildTextField(
                      controller: _notesController,
                      label: S.of(context).notes,
                    ),
                    const SizedBox(height: 20),
                    _buildDateTile(isRegistration: true),
                    const SizedBox(height: 10),
                    SwitchListTile(
                      title: Text(S.of(context).neverExpires),
                      value: _neverExpires,
                      onChanged: (value) {
                        setState(() {
                          _neverExpires = value;
                          if (value) {
                            _expireDate = null;
                          }
                        });
                      },
                    ),
                    if (!_neverExpires)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDateTile(isRegistration: false),
                          if (_expireDate == null)
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 16.0,
                                top: 4.0,
                              ),
                              child: Text(
                                S.of(context).pleaseSelectExpirationDate,
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                        ],
                      ),
                    const SizedBox(height: 10),
                    SwitchListTile(
                      title: Text(S.of(context).favorite),
                      value: _isFavorite,
                      onChanged: (v) => setState(() => _isFavorite = v),
                    ),
                    const SizedBox(height: 10),
                    ListTile(
                      leading: const Icon(Icons.color_lens),
                      title: Text(
                        _selectedColor == null
                            ? S.of(context).pickLoyaltyCardColor
                            : S.of(context).colorSelected,
                      ),
                      trailing:
                          _selectedColor == null
                              ? null
                              : Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: _selectedColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.black),
                                ),
                              ),
                      onTap: _openColorPicker,
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          if (!_formKey.currentState!.validate() ||
                              (!_neverExpires && _expireDate == null)) {
                            if (!_neverExpires && _expireDate == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    S.of(context).pleaseSelectExpirationDate,
                                  ),
                                ),
                              );
                            }
                            return;
                          }
                          _saveSharedCard();
                        },
                        child: Text(S.of(context).saveLoyaltyCardDetails),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Clipper per l’header a gradiente.
class _SoftGradientClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) =>
      Path()
        ..lineTo(size.width, 0)
        ..lineTo(size.width, size.height * 0.8)
        ..cubicTo(
          size.width * 0.7,
          size.height,
          size.width * 0.2,
          size.height,
          0,
          size.height * 0.8,
        )
        ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
