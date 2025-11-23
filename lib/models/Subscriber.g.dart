// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Subscriber.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SubscriberAdapter extends TypeAdapter<Subscriber> {
  @override
  final int typeId = 1;

  @override
  Subscriber read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Subscriber(
      id: fields[0] as String,
      gymName: fields[1] as String,
      ownerName: fields[2] as String,
      ownerPhone: fields[3] as String,
      ownerCnic: fields[4] as String,
      storeName: fields[5] as String,
      country: fields[6] as String,
      city: fields[7] as String,
      address: fields[8] as String,
      membershipStartDate: fields[9] as String,
      monthlyAmount: fields[10] as String,
      membershipExpiryDate: fields[11] as String,
      status: fields[12] as String,
      username: fields[13] as String,
      password: fields[14] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Subscriber obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.gymName)
      ..writeByte(2)
      ..write(obj.ownerName)
      ..writeByte(3)
      ..write(obj.ownerPhone)
      ..writeByte(4)
      ..write(obj.ownerCnic)
      ..writeByte(5)
      ..write(obj.storeName)
      ..writeByte(6)
      ..write(obj.country)
      ..writeByte(7)
      ..write(obj.city)
      ..writeByte(8)
      ..write(obj.address)
      ..writeByte(9)
      ..write(obj.membershipStartDate)
      ..writeByte(10)
      ..write(obj.monthlyAmount)
      ..writeByte(11)
      ..write(obj.membershipExpiryDate)
      ..writeByte(12)
      ..write(obj.status)
      ..writeByte(13)
      ..write(obj.username)
      ..writeByte(14)
      ..write(obj.password);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubscriberAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
