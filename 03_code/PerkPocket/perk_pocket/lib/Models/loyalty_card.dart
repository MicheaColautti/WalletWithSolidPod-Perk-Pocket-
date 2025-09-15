import 'package:hive/hive.dart';

part 'loyalty_card.g.dart';  // Ensure this line is here

@HiveType(typeId: 0)
class LoyaltyCard extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String cardHolder;

  @HiveField(3)
  String cardDescription;

  @HiveField(4)
  DateTime regDate;

  @HiveField(5)
  DateTime expireDate;

  @HiveField(6)
  String barCodeContent;

  @HiveField(7)
  String qrCodeContent;

  @HiveField(8)
  String description;

  @HiveField(9)
  String notes;

  @HiveField(10)
  bool favourite;

  @HiveField(11)
  String lastUsedAt;

  @HiveField(12)
  String frontImgPath;

  @HiveField(13)
  String backImgPath;

  @HiveField(14)
  int cardColor;

  @HiveField(15)
  bool isShared;

  @HiveField(16)
  bool neverExpires;

  @HiveField(17)
  String podFileName; 

  LoyaltyCard(
    this.id,
    this.name,
    this.cardHolder,
    this.cardDescription,
    this.regDate,
    this.expireDate,
    this.barCodeContent,
    this.qrCodeContent,
    this.description,
    this.notes,
    this.favourite,
    this.frontImgPath,
    this.backImgPath,
    this.cardColor,
    this.lastUsedAt,
    this.isShared,
    this.neverExpires,
    this.podFileName,
  );

  bool get isExpired {
    if (expireDate.year < 2020) return false; // ignore unset/invalid dates
    return expireDate.isBefore(DateTime.now());
  }

  bool get isExpiringSoon {
    if (expireDate.year < 2020) return false;
    final now = DateTime.now();
    final threshold = now.add(const Duration(days: 7));
    return expireDate.isAfter(now) && expireDate.isBefore(threshold);
  }
}
