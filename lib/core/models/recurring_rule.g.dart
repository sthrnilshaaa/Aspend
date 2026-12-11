// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_rule.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RecurringRuleAdapter extends TypeAdapter<RecurringRule> {
  @override
  final int typeId = 9;

  @override
  RecurringRule read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RecurringRule(
      id: fields[0] as String?,
      amount: fields[1] as double,
      note: fields[2] as String,
      category: fields[3] as String,
      account: fields[4] as String,
      isIncome: fields[5] as bool,
      frequencyName: fields[6] as String?,
      anchorDay: fields[7] as int?,
      nextDue: fields[8] as DateTime,
      endDate: fields[9] as DateTime?,
      autoPost: fields[10] as bool,
      active: fields[11] as bool,
      createdAt: fields[12] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, RecurringRule obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.amount)
      ..writeByte(2)
      ..write(obj.note)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.account)
      ..writeByte(5)
      ..write(obj.isIncome)
      ..writeByte(6)
      ..write(obj.frequencyName)
      ..writeByte(7)
      ..write(obj.anchorDay)
      ..writeByte(8)
      ..write(obj.nextDue)
      ..writeByte(9)
      ..write(obj.endDate)
      ..writeByte(10)
      ..write(obj.autoPost)
      ..writeByte(11)
      ..write(obj.active)
      ..writeByte(12)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecurringRuleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
