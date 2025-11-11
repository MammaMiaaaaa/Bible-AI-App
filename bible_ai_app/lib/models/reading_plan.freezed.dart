// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReadingPlan _$ReadingPlanFromJson(Map<String, dynamic> json) {
  return _ReadingPlan.fromJson(json);
}

/// @nodoc
mixin _$ReadingPlan {
  String get id => throw _privateConstructorUsedError;
  ReadingPlanMode get mode => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  int? get perDay => throw _privateConstructorUsedError;
  int? get durationDays => throw _privateConstructorUsedError;
  int? get totalChapters => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this ReadingPlan to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReadingPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReadingPlanCopyWith<ReadingPlan> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReadingPlanCopyWith<$Res> {
  factory $ReadingPlanCopyWith(
    ReadingPlan value,
    $Res Function(ReadingPlan) then,
  ) = _$ReadingPlanCopyWithImpl<$Res, ReadingPlan>;
  @useResult
  $Res call({
    String id,
    ReadingPlanMode mode,
    DateTime startDate,
    int? perDay,
    int? durationDays,
    int? totalChapters,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$ReadingPlanCopyWithImpl<$Res, $Val extends ReadingPlan>
    implements $ReadingPlanCopyWith<$Res> {
  _$ReadingPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReadingPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mode = null,
    Object? startDate = null,
    Object? perDay = freezed,
    Object? durationDays = freezed,
    Object? totalChapters = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as ReadingPlanMode,
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            perDay: freezed == perDay
                ? _value.perDay
                : perDay // ignore: cast_nullable_to_non_nullable
                      as int?,
            durationDays: freezed == durationDays
                ? _value.durationDays
                : durationDays // ignore: cast_nullable_to_non_nullable
                      as int?,
            totalChapters: freezed == totalChapters
                ? _value.totalChapters
                : totalChapters // ignore: cast_nullable_to_non_nullable
                      as int?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReadingPlanImplCopyWith<$Res>
    implements $ReadingPlanCopyWith<$Res> {
  factory _$$ReadingPlanImplCopyWith(
    _$ReadingPlanImpl value,
    $Res Function(_$ReadingPlanImpl) then,
  ) = __$$ReadingPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    ReadingPlanMode mode,
    DateTime startDate,
    int? perDay,
    int? durationDays,
    int? totalChapters,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$ReadingPlanImplCopyWithImpl<$Res>
    extends _$ReadingPlanCopyWithImpl<$Res, _$ReadingPlanImpl>
    implements _$$ReadingPlanImplCopyWith<$Res> {
  __$$ReadingPlanImplCopyWithImpl(
    _$ReadingPlanImpl _value,
    $Res Function(_$ReadingPlanImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReadingPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mode = null,
    Object? startDate = null,
    Object? perDay = freezed,
    Object? durationDays = freezed,
    Object? totalChapters = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$ReadingPlanImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as ReadingPlanMode,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        perDay: freezed == perDay
            ? _value.perDay
            : perDay // ignore: cast_nullable_to_non_nullable
                  as int?,
        durationDays: freezed == durationDays
            ? _value.durationDays
            : durationDays // ignore: cast_nullable_to_non_nullable
                  as int?,
        totalChapters: freezed == totalChapters
            ? _value.totalChapters
            : totalChapters // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReadingPlanImpl implements _ReadingPlan {
  const _$ReadingPlanImpl({
    required this.id,
    required this.mode,
    required this.startDate,
    this.perDay,
    this.durationDays,
    this.totalChapters,
    this.createdAt,
  });

  factory _$ReadingPlanImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReadingPlanImplFromJson(json);

  @override
  final String id;
  @override
  final ReadingPlanMode mode;
  @override
  final DateTime startDate;
  @override
  final int? perDay;
  @override
  final int? durationDays;
  @override
  final int? totalChapters;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ReadingPlan(id: $id, mode: $mode, startDate: $startDate, perDay: $perDay, durationDays: $durationDays, totalChapters: $totalChapters, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReadingPlanImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.perDay, perDay) || other.perDay == perDay) &&
            (identical(other.durationDays, durationDays) ||
                other.durationDays == durationDays) &&
            (identical(other.totalChapters, totalChapters) ||
                other.totalChapters == totalChapters) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    mode,
    startDate,
    perDay,
    durationDays,
    totalChapters,
    createdAt,
  );

  /// Create a copy of ReadingPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReadingPlanImplCopyWith<_$ReadingPlanImpl> get copyWith =>
      __$$ReadingPlanImplCopyWithImpl<_$ReadingPlanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReadingPlanImplToJson(this);
  }
}

abstract class _ReadingPlan implements ReadingPlan {
  const factory _ReadingPlan({
    required final String id,
    required final ReadingPlanMode mode,
    required final DateTime startDate,
    final int? perDay,
    final int? durationDays,
    final int? totalChapters,
    final DateTime? createdAt,
  }) = _$ReadingPlanImpl;

  factory _ReadingPlan.fromJson(Map<String, dynamic> json) =
      _$ReadingPlanImpl.fromJson;

  @override
  String get id;
  @override
  ReadingPlanMode get mode;
  @override
  DateTime get startDate;
  @override
  int? get perDay;
  @override
  int? get durationDays;
  @override
  int? get totalChapters;
  @override
  DateTime? get createdAt;

  /// Create a copy of ReadingPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReadingPlanImplCopyWith<_$ReadingPlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReadingPlanDay _$ReadingPlanDayFromJson(Map<String, dynamic> json) {
  return _ReadingPlanDay.fromJson(json);
}

/// @nodoc
mixin _$ReadingPlanDay {
  String get date => throw _privateConstructorUsedError;
  List<String> get chapters => throw _privateConstructorUsedError;
  bool get done => throw _privateConstructorUsedError;

  /// Serializes this ReadingPlanDay to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReadingPlanDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReadingPlanDayCopyWith<ReadingPlanDay> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReadingPlanDayCopyWith<$Res> {
  factory $ReadingPlanDayCopyWith(
    ReadingPlanDay value,
    $Res Function(ReadingPlanDay) then,
  ) = _$ReadingPlanDayCopyWithImpl<$Res, ReadingPlanDay>;
  @useResult
  $Res call({String date, List<String> chapters, bool done});
}

/// @nodoc
class _$ReadingPlanDayCopyWithImpl<$Res, $Val extends ReadingPlanDay>
    implements $ReadingPlanDayCopyWith<$Res> {
  _$ReadingPlanDayCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReadingPlanDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? chapters = null,
    Object? done = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as String,
            chapters: null == chapters
                ? _value.chapters
                : chapters // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            done: null == done
                ? _value.done
                : done // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReadingPlanDayImplCopyWith<$Res>
    implements $ReadingPlanDayCopyWith<$Res> {
  factory _$$ReadingPlanDayImplCopyWith(
    _$ReadingPlanDayImpl value,
    $Res Function(_$ReadingPlanDayImpl) then,
  ) = __$$ReadingPlanDayImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String date, List<String> chapters, bool done});
}

/// @nodoc
class __$$ReadingPlanDayImplCopyWithImpl<$Res>
    extends _$ReadingPlanDayCopyWithImpl<$Res, _$ReadingPlanDayImpl>
    implements _$$ReadingPlanDayImplCopyWith<$Res> {
  __$$ReadingPlanDayImplCopyWithImpl(
    _$ReadingPlanDayImpl _value,
    $Res Function(_$ReadingPlanDayImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReadingPlanDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? chapters = null,
    Object? done = null,
  }) {
    return _then(
      _$ReadingPlanDayImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as String,
        chapters: null == chapters
            ? _value._chapters
            : chapters // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        done: null == done
            ? _value.done
            : done // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReadingPlanDayImpl implements _ReadingPlanDay {
  const _$ReadingPlanDayImpl({
    required this.date,
    required final List<String> chapters,
    required this.done,
  }) : _chapters = chapters;

  factory _$ReadingPlanDayImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReadingPlanDayImplFromJson(json);

  @override
  final String date;
  final List<String> _chapters;
  @override
  List<String> get chapters {
    if (_chapters is EqualUnmodifiableListView) return _chapters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_chapters);
  }

  @override
  final bool done;

  @override
  String toString() {
    return 'ReadingPlanDay(date: $date, chapters: $chapters, done: $done)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReadingPlanDayImpl &&
            (identical(other.date, date) || other.date == date) &&
            const DeepCollectionEquality().equals(other._chapters, _chapters) &&
            (identical(other.done, done) || other.done == done));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    date,
    const DeepCollectionEquality().hash(_chapters),
    done,
  );

  /// Create a copy of ReadingPlanDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReadingPlanDayImplCopyWith<_$ReadingPlanDayImpl> get copyWith =>
      __$$ReadingPlanDayImplCopyWithImpl<_$ReadingPlanDayImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReadingPlanDayImplToJson(this);
  }
}

abstract class _ReadingPlanDay implements ReadingPlanDay {
  const factory _ReadingPlanDay({
    required final String date,
    required final List<String> chapters,
    required final bool done,
  }) = _$ReadingPlanDayImpl;

  factory _ReadingPlanDay.fromJson(Map<String, dynamic> json) =
      _$ReadingPlanDayImpl.fromJson;

  @override
  String get date;
  @override
  List<String> get chapters;
  @override
  bool get done;

  /// Create a copy of ReadingPlanDay
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReadingPlanDayImplCopyWith<_$ReadingPlanDayImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
