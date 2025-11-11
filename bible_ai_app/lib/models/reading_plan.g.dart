// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReadingPlanImpl _$$ReadingPlanImplFromJson(Map<String, dynamic> json) =>
    _$ReadingPlanImpl(
      id: json['id'] as String,
      mode: $enumDecode(_$ReadingPlanModeEnumMap, json['mode']),
      startDate: DateTime.parse(json['startDate'] as String),
      perDay: (json['perDay'] as num?)?.toInt(),
      durationDays: (json['durationDays'] as num?)?.toInt(),
      totalChapters: (json['totalChapters'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ReadingPlanImplToJson(_$ReadingPlanImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mode': _$ReadingPlanModeEnumMap[instance.mode]!,
      'startDate': instance.startDate.toIso8601String(),
      'perDay': instance.perDay,
      'durationDays': instance.durationDays,
      'totalChapters': instance.totalChapters,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

const _$ReadingPlanModeEnumMap = {
  ReadingPlanMode.perDay: 'perDay',
  ReadingPlanMode.duration: 'duration',
};

_$ReadingPlanDayImpl _$$ReadingPlanDayImplFromJson(Map<String, dynamic> json) =>
    _$ReadingPlanDayImpl(
      date: json['date'] as String,
      chapters: (json['chapters'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      done: json['done'] as bool,
    );

Map<String, dynamic> _$$ReadingPlanDayImplToJson(
  _$ReadingPlanDayImpl instance,
) => <String, dynamic>{
  'date': instance.date,
  'chapters': instance.chapters,
  'done': instance.done,
};
