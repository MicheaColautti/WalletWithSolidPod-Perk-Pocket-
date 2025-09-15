// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loyalty_card.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LoyaltyCardAdapter extends TypeAdapter<LoyaltyCard> {
  @override
  final int typeId = 0;

  @override
  LoyaltyCard read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LoyaltyCard(
      fields[0] as int,
      fields[1] as String,
      fields[2] as String,
      fields[3] as String,
      fields[4] as DateTime,
      fields[5] as DateTime,
      fields[6] as String,
      fields[7] as String,
      fields[8] as String,
      fields[9] as String,
      fields[10] as bool,
      fields[12] as String,
      fields[13] as String,
      fields[14] as int,
      fields[11] as String,
      fields[15] as bool,
      fields[16] as bool,
      fields[17] as String,
    );
  }

  @override
  void write(BinaryWriter writer, LoyaltyCard obj) {
    writer
      ..writeByte(18)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.cardHolder)
      ..writeByte(3)
      ..write(obj.cardDescription)
      ..writeByte(4)
      ..write(obj.regDate)
      ..writeByte(5)
      ..write(obj.expireDate)
      ..writeByte(6)
      ..write(obj.barCodeContent)
      ..writeByte(7)
      ..write(obj.qrCodeContent)
      ..writeByte(8)
      ..write(obj.description)
      ..writeByte(9)
      ..write(obj.notes)
      ..writeByte(10)
      ..write(obj.favourite)
      ..writeByte(11)
      ..write(obj.lastUsedAt)
      ..writeByte(12)
      ..write(obj.frontImgPath)
      ..writeByte(13)
      ..write(obj.backImgPath)
      ..writeByte(14)
      ..write(obj.cardColor)
      ..writeByte(15)
      ..write(obj.isShared)
      ..writeByte(16)
      ..write(obj.neverExpires)
      ..writeByte(17)
      ..write(obj.podFileName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoyaltyCardAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
