// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'incident_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$IncidentRecord {
  String get type => throw _privateConstructorUsedError;
  String get outcome => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  double? get mlConfidence => throw _privateConstructorUsedError;
  double? get lat => throw _privateConstructorUsedError;
  double? get lng => throw _privateConstructorUsedError;
  String? get audioPath => throw _privateConstructorUsedError;
  List<String> get contactsNotified => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $IncidentRecordCopyWith<IncidentRecord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IncidentRecordCopyWith<$Res> {
  factory $IncidentRecordCopyWith(
          IncidentRecord value, $Res Function(IncidentRecord) then) =
      _$IncidentRecordCopyWithImpl<$Res, IncidentRecord>;
  @useResult
  $Res call(
      {String type,
      String outcome,
      DateTime timestamp,
      double? mlConfidence,
      double? lat,
      double? lng,
      String? audioPath,
      List<String> contactsNotified});
}

/// @nodoc
class _$IncidentRecordCopyWithImpl<$Res, $Val extends IncidentRecord>
    implements $IncidentRecordCopyWith<$Res> {
  _$IncidentRecordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? outcome = null,
    Object? timestamp = null,
    Object? mlConfidence = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? audioPath = freezed,
    Object? contactsNotified = null,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      outcome: null == outcome
          ? _value.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      mlConfidence: freezed == mlConfidence
          ? _value.mlConfidence
          : mlConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
      audioPath: freezed == audioPath
          ? _value.audioPath
          : audioPath // ignore: cast_nullable_to_non_nullable
              as String?,
      contactsNotified: null == contactsNotified
          ? _value.contactsNotified
          : contactsNotified // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IncidentRecordImplCopyWith<$Res>
    implements $IncidentRecordCopyWith<$Res> {
  factory _$$IncidentRecordImplCopyWith(_$IncidentRecordImpl value,
          $Res Function(_$IncidentRecordImpl) then) =
      __$$IncidentRecordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String type,
      String outcome,
      DateTime timestamp,
      double? mlConfidence,
      double? lat,
      double? lng,
      String? audioPath,
      List<String> contactsNotified});
}

/// @nodoc
class __$$IncidentRecordImplCopyWithImpl<$Res>
    extends _$IncidentRecordCopyWithImpl<$Res, _$IncidentRecordImpl>
    implements _$$IncidentRecordImplCopyWith<$Res> {
  __$$IncidentRecordImplCopyWithImpl(
      _$IncidentRecordImpl _value, $Res Function(_$IncidentRecordImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? outcome = null,
    Object? timestamp = null,
    Object? mlConfidence = freezed,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? audioPath = freezed,
    Object? contactsNotified = null,
  }) {
    return _then(_$IncidentRecordImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      outcome: null == outcome
          ? _value.outcome
          : outcome // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      mlConfidence: freezed == mlConfidence
          ? _value.mlConfidence
          : mlConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double?,
      audioPath: freezed == audioPath
          ? _value.audioPath
          : audioPath // ignore: cast_nullable_to_non_nullable
              as String?,
      contactsNotified: null == contactsNotified
          ? _value._contactsNotified
          : contactsNotified // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$IncidentRecordImpl implements _IncidentRecord {
  const _$IncidentRecordImpl(
      {required this.type,
      required this.outcome,
      required this.timestamp,
      this.mlConfidence,
      this.lat,
      this.lng,
      this.audioPath,
      final List<String> contactsNotified = const []})
      : _contactsNotified = contactsNotified;

  @override
  final String type;
  @override
  final String outcome;
  @override
  final DateTime timestamp;
  @override
  final double? mlConfidence;
  @override
  final double? lat;
  @override
  final double? lng;
  @override
  final String? audioPath;
  final List<String> _contactsNotified;
  @override
  @JsonKey()
  List<String> get contactsNotified {
    if (_contactsNotified is EqualUnmodifiableListView)
      return _contactsNotified;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contactsNotified);
  }

  @override
  String toString() {
    return 'IncidentRecord(type: $type, outcome: $outcome, timestamp: $timestamp, mlConfidence: $mlConfidence, lat: $lat, lng: $lng, audioPath: $audioPath, contactsNotified: $contactsNotified)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IncidentRecordImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.mlConfidence, mlConfidence) ||
                other.mlConfidence == mlConfidence) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.audioPath, audioPath) ||
                other.audioPath == audioPath) &&
            const DeepCollectionEquality()
                .equals(other._contactsNotified, _contactsNotified));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      outcome,
      timestamp,
      mlConfidence,
      lat,
      lng,
      audioPath,
      const DeepCollectionEquality().hash(_contactsNotified));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IncidentRecordImplCopyWith<_$IncidentRecordImpl> get copyWith =>
      __$$IncidentRecordImplCopyWithImpl<_$IncidentRecordImpl>(
          this, _$identity);
}

abstract class _IncidentRecord implements IncidentRecord {
  const factory _IncidentRecord(
      {required final String type,
      required final String outcome,
      required final DateTime timestamp,
      final double? mlConfidence,
      final double? lat,
      final double? lng,
      final String? audioPath,
      final List<String> contactsNotified}) = _$IncidentRecordImpl;

  @override
  String get type;
  @override
  String get outcome;
  @override
  DateTime get timestamp;
  @override
  double? get mlConfidence;
  @override
  double? get lat;
  @override
  double? get lng;
  @override
  String? get audioPath;
  @override
  List<String> get contactsNotified;
  @override
  @JsonKey(ignore: true)
  _$$IncidentRecordImplCopyWith<_$IncidentRecordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
