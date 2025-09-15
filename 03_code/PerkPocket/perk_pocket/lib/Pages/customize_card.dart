import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import 'package:perk_pocket/Models/loyalty_card.dart';
import 'package:perk_pocket/Pages/card_container.dart';
import 'package:perk_pocket/Pages/home.dart';
import 'package:perk_pocket/utils/turtle_converter.dart';
import 'package:solidpod/solidpod.dart';
import 'dart:io';
import '../controllers/card_controller.dart';
import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;
import 'package:perk_pocket/generated/l10n.dart';
import 'package:perk_pocket/Pages/scan_card.dart';

class SoftGradientClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // Using a cubic curve to form a custom soft curve (uncomment to use)

    Path path = Path();
    // Start at the top-left corner.
    path.moveTo(0, 0);
    // Draw the top edge.
    path.lineTo(size.width, 0);
    // Draw the right edge down to 80% of the height.
    path.lineTo(size.width, size.height * 0.8);
    // Draw a cubic curve from bottom-right to bottom-left.
    // Adjust the control points to tweak the curve's softness.
    path.cubicTo(
      size.width * 0.7,
      size.height, // Control Point 1: adjust for curve tightness
      size.width * 0.2,
      size.height, // Control Point 2: adjust for curve tightness
      0,
      size.height *
          0.8, // End point: determines the curve's depth at the left edge
    );
    // Close the path back to the top-left.
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class CustomizeLoyaltyCard extends StatefulWidget {
  final String barcodeContent;
  final String qrCodeContent;
  final String cardData;
  final LoyaltyCard? existingCard;

  const CustomizeLoyaltyCard({
    Key? key,
    this.existingCard,
    required this.cardData,
    required this.barcodeContent,
    required this.qrCodeContent,
  }) : super(key: key);

  @override
  State<CustomizeLoyaltyCard> createState() => _CustomizeLoyaltyCardState();
}

class _CustomizeLoyaltyCardState extends State<CustomizeLoyaltyCard> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for TextFields
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _cardDescriptionController =
      TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  final TextEditingController _qrCodeController = TextEditingController();

  DateTime? _regDate;
  DateTime? _expireDate;
  bool _isFavorite = false;
  File? _frontImage;
  File? _backImage;
  Color? _selectedColor;
  bool _neverExpires = false;

  final LoyaltyCardController _cardController = LoyaltyCardController();

  @override
  void initState() {
    super.initState();
    if (widget.existingCard != null) {
      final card = widget.existingCard!;
      _nameController.text = card.name;
      _cardHolderController.text = card.cardHolder;
      _cardDescriptionController.text = card.cardDescription;
      _notesController.text = card.notes;
      _barcodeController.text = card.barCodeContent;
      _qrCodeController.text = card.qrCodeContent;
      _regDate = card.regDate;

      _expireDate = card.expireDate;
      _neverExpires = card.neverExpires;
      if (_neverExpires) {
        _expireDate = null;
      }
      _isFavorite = card.favourite;
      if (card.frontImgPath.isNotEmpty) _frontImage = File(card.frontImgPath);
      if (card.backImgPath.isNotEmpty) _backImage = File(card.backImgPath);
      _selectedColor = Color(card.cardColor);
    } else {
      _barcodeController.text = widget.barcodeContent;
      _qrCodeController.text = widget.qrCodeContent;
    }
  }

  Future<void> _pickDate(BuildContext context, bool isRegDate) async {
    if (isRegDate) {
      // Registration date picker: allow any date between today and the future.
      DateTime? picked = await showDatePicker(
        context: context,
        initialDate: _regDate ?? DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(9999),
      );
      if (picked != null) {
        setState(() {
          _regDate = picked;
          // If expiration date is already set but is not strictly after the new registration date, reset it.
          if (_expireDate == null || !_expireDate!.isAfter(picked)) {
            _expireDate = null;
          }
        });
      }
    } else {
      // Expiration date picker: allow any date between registration date + 1 and a far-future date
      DateTime minDate = _regDate!.add(Duration(days: 1));
      // Set lastDate to a far-future date; adjust as needed
      DateTime maxDate = DateTime(9999, 12, 31);

      // Use minDate as the initialDate if _expireDate is null
      DateTime initialDate = _expireDate ?? minDate;

      DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate,
        firstDate: minDate,
        lastDate: maxDate,
      );
      if (picked != null) {
        setState(() {
          _expireDate = picked;
        });
      }
    }
  }

  // Image Picker Function (Using custom camera with overlay)
  Future<void> _pickImage(bool isFront) async {
    final imagePath = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CameraWithOverlay()),
    );
    if (imagePath != null) {
      setState(() {
        if (isFront) {
          _frontImage = File(imagePath);
        } else {
          _backImage = File(imagePath);
        }
      });
    }
  }

  // Color Picker Function
  Future<void> _pickColor() async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(S.of(context).pickLoyaltyCardColor),
          content: Wrap(
            children: [
              _colorOption(Colors.redAccent),
              _colorOption(Colors.orangeAccent),
              _colorOption(Colors.pinkAccent),
              _colorOption(Colors.blueAccent),
              _colorOption(Colors.cyanAccent),
              _colorOption(Colors.greenAccent),
              _colorOption(Colors.lightGreenAccent),
              _colorOption(const Color.fromARGB(255, 55, 103, 0)), //darkgreen
              _colorOption(Colors.lime),
              _colorOption(Colors.yellow),
              _colorOption(Colors.purpleAccent),
              _colorOption(const Color.fromARGB(255, 86, 5, 100)), //violet
            ],
          ),
        );
      },
    );
  }

  Widget _colorOption(Color color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColor = color;
        });
        Navigator.pop(context);
      },
      child: Container(
        margin: EdgeInsets.all(5),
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
  }

  void _saveLoyaltyCard() async {
    if (!_formKey.currentState!.validate()) return;

    // If never expires is true, set a far-future expiration date
    final DateTime effectiveExpireDate =
        _neverExpires ? DateTime(2100, 1, 1) : (_expireDate ?? DateTime.now());

    // Use consistent pod filename based on existing card or generate new
    final fileName =
        widget.existingCard?.podFileName ??
        '${_nameController.text.replaceAll(' ', '_')}_${DateTime.now().millisecondsSinceEpoch}.ttl';

    final updatedCard = LoyaltyCard(
      widget.existingCard?.id ?? DateTime.now().millisecondsSinceEpoch,
      _nameController.text,
      _cardHolderController.text,
      _cardDescriptionController.text,
      _regDate ?? DateTime.now(),
      // Use _neverExpires to determine expiration date
      _neverExpires ? DateTime(2100, 1, 1) : (_expireDate ?? DateTime.now()),
      _barcodeController.text,
      _qrCodeController.text,
      '', // Optional field: description
      _notesController.text,
      _isFavorite,
      _frontImage?.path ?? '',
      _backImage?.path ?? '',
      _selectedColor?.value ?? 0xFFFFF8E1,
      DateTime.now().toIso8601String(),
      false,
      _neverExpires,
      fileName,
    );

    if (widget.existingCard != null) {
      await _cardController.updateLoyaltyCard(updatedCard);
    } else {
      await _cardController.addLoyaltyCard(updatedCard);
    }

    // ✅ Auto-upload to Solid Pod
    final isLoggedIn = await checkLoggedIn();
    if (isLoggedIn) {
      final ttl = convertCardToTurtle(updatedCard);
      final filename = updatedCard.name.replaceAll(' ', '_');
      try {
        await writePod(
          'perk-pocket/$filename.ttl',
          ttl,
          context,
          const HomePage(),
          encrypted: false,
        );
      } catch (e) {
        print("❌ Auto-upload failed: $e");
      }
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder:
            (_) => HomePage(
              snackbarMessage:
                  widget.existingCard != null
                      ? S.of(context).cardUpdatedSuccessfully
                      : S.of(context).cardSavedSuccessfully,
            ),
      ),
      (route) => false,
    );
  }

  // Funzione che costruisce il widget per l'aggiunta di Barcode/QR Code
  Widget _buildCodeWidget() {
    // Se nessun codice è presente, mostra entrambi i pulsanti
    if (_barcodeController.text.isEmpty && _qrCodeController.text.isEmpty) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
            onPressed: () => _startScanning('barcode'),
            child: Text(S.of(context).addBarcode),
          ),
          ElevatedButton(
            onPressed: () => _startScanning('qr'),
            child: Text(S.of(context).addQrCode),
          ),
        ],
      );
    }
    //Barcode missing
    else if (_barcodeController.text.isEmpty) {
      return ElevatedButton(
        onPressed: () => _startScanning('barcode'),
        child: Text(S.of(context).addBarcode),
      );
    }
    //QR missing
    else if (_qrCodeController.text.isEmpty) {
      return ElevatedButton(
        onPressed: () => _startScanning('qr'),
        child: Text(S.of(context).addQrCode),
      );
    }
    //
    else {
      return Column();
    }
  }

  // Adding one or another code.
  void _startScanning(String codeType) async {
    final scannedCode = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ScanLoyaltyCard(returnScanResult: true),
      ),
    );
    if (scannedCode != null &&
        scannedCode is String &&
        scannedCode.isNotEmpty) {
      setState(() {
        if (codeType == 'barcode') {
          _barcodeController.text = scannedCode;
        } else {
          _qrCodeController.text = scannedCode;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      // ---------- Softer AppBar ----------
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(''),
      ),

      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // ------------- Softer gradient with a curved bottom -------------
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: SoftGradientClipper(),
              child: Container(
                height: screenSize.height * 0.23,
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

          // White container (lower portion)
          Positioned(
            top: screenSize.height * 0.23,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: screenSize.height * 0.023,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),

          // Card preview positioned between the gradient and white container
          Positioned(
            top: screenSize.height * 0.08,
            left: 0,
            right: 0,
            child: Center(child: _buildCardPreview()),
          ),

          // Scrollable form with inputs
          Positioned(
            top: screenSize.height * 0.34,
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

                    const SizedBox(height: 10),
                    const SizedBox(height: 20),

                    // LoyaltyCard Name
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: S.of(context).loyaltyCardName,
                        border: OutlineInputBorder(),
                      ),
                      inputFormatters: [LengthLimitingTextInputFormatter(20)],
                      validator:
                          (value) =>
                              value!.isEmpty
                                  ? S.of(context).enterLoyaltyCardName
                                  : null,
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 10),

                    // LoyaltyCard Holder Name
                    TextFormField(
                      controller: _cardHolderController,
                      decoration: InputDecoration(
                        labelText: S.of(context).loyaltyCardHolder,
                        border: OutlineInputBorder(),
                      ),
                      inputFormatters: [LengthLimitingTextInputFormatter(31)],
                      validator:
                          (value) =>
                              value!.isEmpty
                                  ? S.of(context).enterLoyaltyCardHolder
                                  : null,
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 10),

                    // LoyaltyCard Description
                    TextFormField(
                      inputFormatters: [LengthLimitingTextInputFormatter(72)],
                      controller: _cardDescriptionController,
                      decoration: InputDecoration(
                        labelText: S.of(context).loyaltyCardDescription,
                        border: OutlineInputBorder(),
                      ),

                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0.0),
                      child: _buildCodeWidget(),
                    ),
                    const SizedBox(height: 10),

                    ListTile(
                      title: Text(
                        _regDate == null
                            ? S.of(context).selectRegistrationDate
                            : '${S.of(context).registrationDate}: ${DateFormat('yyyy-MM-dd').format(_regDate!)}',
                      ),
                      leading: const Icon(Icons.calendar_today),
                      onTap: () => _pickDate(context, true),
                    ),
                    const SizedBox(height: 10),

                    SwitchListTile(
                      title: Text(S.of(context).neverExpires),
                      value: _neverExpires,
                      onChanged: (value) {
                        setState(() {
                          _neverExpires = value;
                          if (_neverExpires) {
                            _expireDate = null;
                          }
                        });
                      },
                    ),

                    if (!_neverExpires)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            enabled: true,
                            title: Text(
                              _expireDate == null
                                  ? S.of(context).selectExpirationDate
                                  : '${S.of(context).expirationDate}: ${DateFormat('yyyy-MM-dd').format(_expireDate!)}',
                            ),
                            leading: const Icon(Icons.calendar_today),
                            onTap: () => _pickDate(context, false),
                          ),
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
                    // Notes
                    TextFormField(
                      controller: _notesController,
                      decoration: InputDecoration(
                        labelText: S.of(context).notes,
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Favorite Toggle
                    SwitchListTile(
                      title: Text(S.of(context).favorite),
                      value: _isFavorite,
                      onChanged: (value) {
                        setState(() {
                          _isFavorite = value;
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    // Front Image Picker
                    ListTile(
                      leading: const Icon(Icons.camera_alt),
                      title: Text(
                        _frontImage == null
                            ? S.of(context).pickFrontImage
                            : S.of(context).frontImageSelected,
                      ),
                      onTap: () => _pickImage(true),
                    ),
                    const SizedBox(height: 10),
                    // Back Image Picker
                    ListTile(
                      leading: const Icon(Icons.camera_alt),
                      title: Text(
                        _backImage == null
                            ? S.of(context).pickBackImage
                            : S.of(context).backImageSelected,
                      ),
                      onTap: () => _pickImage(false),
                    ),
                    const SizedBox(height: 10),
                    // Color Picker
                    ListTile(
                      leading: const Icon(Icons.color_lens),
                      title: Text(
                        _selectedColor == null
                            ? S.of(context).pickLoyaltyCardColor
                            : S.of(context).colorSelected,
                      ),
                      trailing:
                          _selectedColor != null
                              ? Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: _selectedColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: 1,
                                    color: Colors.black,
                                  ),
                                ),
                              )
                              : null,
                      onTap: _pickColor,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue[200],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => _startScanning('barcode'),
                          child: Text(S.of(context).refreshBarcode),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightBlue[200],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => _startScanning('qr'),
                          child: Text(S.of(context).refreshQrCode),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Save Button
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
                          _saveLoyaltyCard();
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

  // ------------------- Card Preview -------------------
  Widget _buildCardPreview() {
    // Build a temporary LoyaltyCard for preview
    LoyaltyCard tempCard = LoyaltyCard(
      0, // Temporary ID
      _nameController.text.isEmpty
          ? S.of(context).cardName
          : _nameController.text,
      _cardHolderController.text.isEmpty
          ? S.of(context).cardHolder
          : _cardHolderController.text,
      _cardDescriptionController.text,
      DateTime.now(),
      _expireDate ?? DateTime(2100, 1, 1),
      _barcodeController.text,
      _qrCodeController.text,
      '',
      _notesController.text,
      _isFavorite,
      _frontImage?.path ?? '',
      _backImage?.path ?? '',
      _selectedColor?.value ?? Colors.orangeAccent.value,
      DateTime.now().toIso8601String(),
      false,
      _neverExpires,
      '',
    );

    return SizedBox(
      width: 370,
      height: 220,
      child: LoyaltyCardContainer(
        key: UniqueKey(),
        loyaltyCard: tempCard,
        disableExpiryStyle:
            _expireDate == null, // 👈 Hides tag until user picks a date
        onTap: () {},
        onDelete: () {},
        onFavoriteToggle: () {},
      ),
    );
  }
}

// Custom Camera with Overlay Widget

class CameraWithOverlay extends StatefulWidget {
  const CameraWithOverlay({Key? key}) : super(key: key);

  @override
  _CameraWithOverlayState createState() => _CameraWithOverlayState();
}

class _CameraWithOverlayState extends State<CameraWithOverlay> {
  CameraController? _controller;
  late List<CameraDescription> _cameras;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    _cameras = await availableCameras();
    _controller = CameraController(
      _cameras.first,
      ResolutionPreset.high,
      enableAudio: false,
    );
    await _controller!.initialize();
    if (!mounted) return;
    setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _captureImage() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    final imageXFile = await _controller!.takePicture();
    final imageBytes = await File(imageXFile.path).readAsBytes();
    final capturedImage = img.decodeImage(imageBytes);

    if (capturedImage == null) {
      Navigator.pop(context, imageXFile.path);
      return;
    }

    // 1) Recreate the exact same cutoutRect you paint on-screen
    final screenSize = MediaQuery.of(context).size;
    final cutoutRect = Rect.fromCenter(
      center: Offset(screenSize.width / 2, screenSize.height / 2),
      width: screenSize.width * 0.8,
      height: screenSize.height * 0.28,
    );

    // 2) Compute scale factors image‑pixels ↔ screen‑points
    final scaleX = capturedImage.width / screenSize.width;
    final scaleY = capturedImage.height / screenSize.height;

    // 3) Derive crop coords directly from cutoutRect
    final cropX = (cutoutRect.left * scaleX).round();
    final cropY = (cutoutRect.top * scaleY).round();
    final cropWidth = (cutoutRect.width * scaleX).round();
    final cropHeight = (cutoutRect.height * scaleY).round();

    // 4) Perform the crop
    final croppedImg = img.copyCrop(
      capturedImage,
      cropX,
      cropY,
      cropWidth,
      cropHeight,
    );

    // 5) Save and return path
    final croppedBytes = img.encodeJpg(croppedImg);
    final croppedFilePath = imageXFile.path.replaceFirst(
      '.jpg',
      '_cropped.jpg',
    );
    await File(croppedFilePath).writeAsBytes(croppedBytes);
    Navigator.pop(context, croppedFilePath);
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: CameraPreview(_controller!)),
          CustomPaint(
            size: MediaQuery.of(context).size,
            painter: OverlayPainter(),
          ),
          Positioned(
            bottom: 40,
            left: MediaQuery.of(context).size.width / 2 - 30,
            child: FloatingActionButton(
              onPressed: _captureImage,
              child: const Icon(Icons.camera_alt),
            ),
          ),
        ],
      ),
    );
  }
}

class OverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final overlayPaint =
        Paint()
          ..color = Colors.black.withOpacity(0.5)
          ..style = PaintingStyle.fill;

    final fullRect = Offset.zero & size;
    final cutoutRect = Rect.fromCenter(
      center: size.center(Offset.zero),
      width: size.width * 0.8,
      height: size.height * 0.28,
    );

    final path = Path.combine(
      PathOperation.difference,
      Path()..addRect(fullRect),
      Path()..addRect(cutoutRect),
    );
    canvas.drawPath(path, overlayPaint);

    final borderPaint =
        Paint()
          ..color = Colors.white
          ..strokeWidth = 3
          ..style = PaintingStyle.stroke;
    canvas.drawRect(cutoutRect, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
