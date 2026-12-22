// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SettingsAdapter extends TypeAdapter<Settings> {
  @override
  final int typeId = 4;

  @override
  Settings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Settings(
      fields[0] as int,
      allowAdminToChangeFee: fields[1] as String?,
      allowAdminToAssignTrainer: fields[2] as String?,
      allowAdminToInputTrainerFee: fields[3] as String?,
      keepGenderSensitive: fields[4] as String?,
      checkExtraServicesWhenAddFee: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Settings obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.allowAdminToChangeFee)
      ..writeByte(2)
      ..write(obj.allowAdminToAssignTrainer)
      ..writeByte(3)
      ..write(obj.allowAdminToInputTrainerFee)
      ..writeByte(4)
      ..write(obj.keepGenderSensitive)
      ..writeByte(5)
      ..write(obj.checkExtraServicesWhenAddFee);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
