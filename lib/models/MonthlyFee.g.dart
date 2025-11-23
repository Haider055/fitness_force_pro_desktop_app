// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'MonthlyFee.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MonthlyFeeAdapter extends TypeAdapter<MonthlyFee> {
  @override
  final int typeId = 2;

  @override
  MonthlyFee read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MonthlyFee(
      id: fields[0] as String?,
      standardFeeAmount: fields[1] as String?,
      specialTrainingAmount: fields[2] as String?,
      admissionFeeAmount: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, MonthlyFee obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.standardFeeAmount)
      ..writeByte(2)
      ..write(obj.specialTrainingAmount)
      ..writeByte(3)
      ..write(obj.admissionFeeAmount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MonthlyFeeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
