import 'package:freezed_annotation/freezed_annotation.dart';

part 'devotional.freezed.dart';
part 'devotional.g.dart';

@freezed
class DevotionalEntry with _$DevotionalEntry {
  const factory DevotionalEntry({
    required String verseRef,
    required String verseText,
    required String title,
    required String keyMessage,
    required String application,
    required String encouragement,
    required String prayer,
    String? id,
    DateTime? createdAt,
  }) = _DevotionalEntry;

  factory DevotionalEntry.fromJson(Map<String, dynamic> json) => _$DevotionalEntryFromJson(json);
}

