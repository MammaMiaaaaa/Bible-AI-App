import 'package:freezed_annotation/freezed_annotation.dart';

part 'reading_plan.freezed.dart';
part 'reading_plan.g.dart';

enum ReadingPlanMode { perDay, duration }

@freezed
class ReadingPlan with _$ReadingPlan {
  const factory ReadingPlan({
    required String id,
    required ReadingPlanMode mode,
    required DateTime startDate,
    int? perDay,
    int? durationDays,
    int? totalChapters,
    DateTime? createdAt,
  }) = _ReadingPlan;

  factory ReadingPlan.fromJson(Map<String, dynamic> json) => _$ReadingPlanFromJson(json);
}

@freezed
class ReadingPlanDay with _$ReadingPlanDay {
  const factory ReadingPlanDay({
    required String date,
    required List<String> chapters,
    required bool done,
  }) = _ReadingPlanDay;

  factory ReadingPlanDay.fromJson(Map<String, dynamic> json) => _$ReadingPlanDayFromJson(json);
}

