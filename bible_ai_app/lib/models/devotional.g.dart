// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'devotional.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DevotionalEntryImpl _$$DevotionalEntryImplFromJson(
  Map<String, dynamic> json,
) => _$DevotionalEntryImpl(
  verseRef: json['verseRef'] as String,
  verseText: json['verseText'] as String,
  title: json['title'] as String,
  keyMessage: json['keyMessage'] as String,
  application: json['application'] as String,
  encouragement: json['encouragement'] as String,
  prayer: json['prayer'] as String,
  id: json['id'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$DevotionalEntryImplToJson(
  _$DevotionalEntryImpl instance,
) => <String, dynamic>{
  'verseRef': instance.verseRef,
  'verseText': instance.verseText,
  'title': instance.title,
  'keyMessage': instance.keyMessage,
  'application': instance.application,
  'encouragement': instance.encouragement,
  'prayer': instance.prayer,
  'id': instance.id,
  'createdAt': instance.createdAt?.toIso8601String(),
};
