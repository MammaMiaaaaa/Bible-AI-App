// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'devotional.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DevotionalEntry _$DevotionalEntryFromJson(Map<String, dynamic> json) {
  return _DevotionalEntry.fromJson(json);
}

/// @nodoc
mixin _$DevotionalEntry {
  String get verseRef => throw _privateConstructorUsedError;
  String get verseText => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get keyMessage => throw _privateConstructorUsedError;
  String get application => throw _privateConstructorUsedError;
  String get encouragement => throw _privateConstructorUsedError;
  String get prayer => throw _privateConstructorUsedError;
  String? get id => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this DevotionalEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DevotionalEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DevotionalEntryCopyWith<DevotionalEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DevotionalEntryCopyWith<$Res> {
  factory $DevotionalEntryCopyWith(
    DevotionalEntry value,
    $Res Function(DevotionalEntry) then,
  ) = _$DevotionalEntryCopyWithImpl<$Res, DevotionalEntry>;
  @useResult
  $Res call({
    String verseRef,
    String verseText,
    String title,
    String keyMessage,
    String application,
    String encouragement,
    String prayer,
    String? id,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$DevotionalEntryCopyWithImpl<$Res, $Val extends DevotionalEntry>
    implements $DevotionalEntryCopyWith<$Res> {
  _$DevotionalEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DevotionalEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verseRef = null,
    Object? verseText = null,
    Object? title = null,
    Object? keyMessage = null,
    Object? application = null,
    Object? encouragement = null,
    Object? prayer = null,
    Object? id = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            verseRef: null == verseRef
                ? _value.verseRef
                : verseRef // ignore: cast_nullable_to_non_nullable
                      as String,
            verseText: null == verseText
                ? _value.verseText
                : verseText // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            keyMessage: null == keyMessage
                ? _value.keyMessage
                : keyMessage // ignore: cast_nullable_to_non_nullable
                      as String,
            application: null == application
                ? _value.application
                : application // ignore: cast_nullable_to_non_nullable
                      as String,
            encouragement: null == encouragement
                ? _value.encouragement
                : encouragement // ignore: cast_nullable_to_non_nullable
                      as String,
            prayer: null == prayer
                ? _value.prayer
                : prayer // ignore: cast_nullable_to_non_nullable
                      as String,
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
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
abstract class _$$DevotionalEntryImplCopyWith<$Res>
    implements $DevotionalEntryCopyWith<$Res> {
  factory _$$DevotionalEntryImplCopyWith(
    _$DevotionalEntryImpl value,
    $Res Function(_$DevotionalEntryImpl) then,
  ) = __$$DevotionalEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String verseRef,
    String verseText,
    String title,
    String keyMessage,
    String application,
    String encouragement,
    String prayer,
    String? id,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$DevotionalEntryImplCopyWithImpl<$Res>
    extends _$DevotionalEntryCopyWithImpl<$Res, _$DevotionalEntryImpl>
    implements _$$DevotionalEntryImplCopyWith<$Res> {
  __$$DevotionalEntryImplCopyWithImpl(
    _$DevotionalEntryImpl _value,
    $Res Function(_$DevotionalEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DevotionalEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verseRef = null,
    Object? verseText = null,
    Object? title = null,
    Object? keyMessage = null,
    Object? application = null,
    Object? encouragement = null,
    Object? prayer = null,
    Object? id = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$DevotionalEntryImpl(
        verseRef: null == verseRef
            ? _value.verseRef
            : verseRef // ignore: cast_nullable_to_non_nullable
                  as String,
        verseText: null == verseText
            ? _value.verseText
            : verseText // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        keyMessage: null == keyMessage
            ? _value.keyMessage
            : keyMessage // ignore: cast_nullable_to_non_nullable
                  as String,
        application: null == application
            ? _value.application
            : application // ignore: cast_nullable_to_non_nullable
                  as String,
        encouragement: null == encouragement
            ? _value.encouragement
            : encouragement // ignore: cast_nullable_to_non_nullable
                  as String,
        prayer: null == prayer
            ? _value.prayer
            : prayer // ignore: cast_nullable_to_non_nullable
                  as String,
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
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
class _$DevotionalEntryImpl implements _DevotionalEntry {
  const _$DevotionalEntryImpl({
    required this.verseRef,
    required this.verseText,
    required this.title,
    required this.keyMessage,
    required this.application,
    required this.encouragement,
    required this.prayer,
    this.id,
    this.createdAt,
  });

  factory _$DevotionalEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DevotionalEntryImplFromJson(json);

  @override
  final String verseRef;
  @override
  final String verseText;
  @override
  final String title;
  @override
  final String keyMessage;
  @override
  final String application;
  @override
  final String encouragement;
  @override
  final String prayer;
  @override
  final String? id;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'DevotionalEntry(verseRef: $verseRef, verseText: $verseText, title: $title, keyMessage: $keyMessage, application: $application, encouragement: $encouragement, prayer: $prayer, id: $id, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DevotionalEntryImpl &&
            (identical(other.verseRef, verseRef) ||
                other.verseRef == verseRef) &&
            (identical(other.verseText, verseText) ||
                other.verseText == verseText) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.keyMessage, keyMessage) ||
                other.keyMessage == keyMessage) &&
            (identical(other.application, application) ||
                other.application == application) &&
            (identical(other.encouragement, encouragement) ||
                other.encouragement == encouragement) &&
            (identical(other.prayer, prayer) || other.prayer == prayer) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    verseRef,
    verseText,
    title,
    keyMessage,
    application,
    encouragement,
    prayer,
    id,
    createdAt,
  );

  /// Create a copy of DevotionalEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DevotionalEntryImplCopyWith<_$DevotionalEntryImpl> get copyWith =>
      __$$DevotionalEntryImplCopyWithImpl<_$DevotionalEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DevotionalEntryImplToJson(this);
  }
}

abstract class _DevotionalEntry implements DevotionalEntry {
  const factory _DevotionalEntry({
    required final String verseRef,
    required final String verseText,
    required final String title,
    required final String keyMessage,
    required final String application,
    required final String encouragement,
    required final String prayer,
    final String? id,
    final DateTime? createdAt,
  }) = _$DevotionalEntryImpl;

  factory _DevotionalEntry.fromJson(Map<String, dynamic> json) =
      _$DevotionalEntryImpl.fromJson;

  @override
  String get verseRef;
  @override
  String get verseText;
  @override
  String get title;
  @override
  String get keyMessage;
  @override
  String get application;
  @override
  String get encouragement;
  @override
  String get prayer;
  @override
  String? get id;
  @override
  DateTime? get createdAt;

  /// Create a copy of DevotionalEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DevotionalEntryImplCopyWith<_$DevotionalEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
