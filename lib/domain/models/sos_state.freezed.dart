// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sos_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$SosState {
  SosStatus get status => throw _privateConstructorUsedError;
  int get countdownSeconds => throw _privateConstructorUsedError;
  double? get mlConfidence => throw _privateConstructorUsedError;
  Object? get locationLatLng => throw _privateConstructorUsedError;
  DateTime? get triggeredAt => throw _privateConstructorUsedError;
  String? get sessionId => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $SosStateCopyWith<SosState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SosStateCopyWith<$Res> {
  factory $SosStateCopyWith(SosState value, $Res Function(SosState) then) =
      _$SosStateCopyWithImpl<$Res, SosState>;
  @useResult
  $Res call(
      {SosStatus status,
      int countdownSeconds,
      double? mlConfidence,
      Object? locationLatLng,
      DateTime? triggeredAt,
      String? sessionId});
}

/// @nodoc
class _$SosStateCopyWithImpl<$Res, $Val extends SosState>
    implements $SosStateCopyWith<$Res> {
  _$SosStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? countdownSeconds = null,
    Object? mlConfidence = freezed,
    Object? locationLatLng = freezed,
    Object? triggeredAt = freezed,
    Object? sessionId = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SosStatus,
      countdownSeconds: null == countdownSeconds
          ? _value.countdownSeconds
          : countdownSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      mlConfidence: freezed == mlConfidence
          ? _value.mlConfidence
          : mlConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      locationLatLng:
          freezed == locationLatLng ? _value.locationLatLng : locationLatLng,
      triggeredAt: freezed == triggeredAt
          ? _value.triggeredAt
          : triggeredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      sessionId: freezed == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SosStateImplCopyWith<$Res>
    implements $SosStateCopyWith<$Res> {
  factory _$$SosStateImplCopyWith(
          _$SosStateImpl value, $Res Function(_$SosStateImpl) then) =
      __$$SosStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {SosStatus status,
      int countdownSeconds,
      double? mlConfidence,
      Object? locationLatLng,
      DateTime? triggeredAt,
      String? sessionId});
}

/// @nodoc
class __$$SosStateImplCopyWithImpl<$Res>
    extends _$SosStateCopyWithImpl<$Res, _$SosStateImpl>
    implements _$$SosStateImplCopyWith<$Res> {
  __$$SosStateImplCopyWithImpl(
      _$SosStateImpl _value, $Res Function(_$SosStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? countdownSeconds = null,
    Object? mlConfidence = freezed,
    Object? locationLatLng = freezed,
    Object? triggeredAt = freezed,
    Object? sessionId = freezed,
  }) {
    return _then(_$SosStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as SosStatus,
      countdownSeconds: null == countdownSeconds
          ? _value.countdownSeconds
          : countdownSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      mlConfidence: freezed == mlConfidence
          ? _value.mlConfidence
          : mlConfidence // ignore: cast_nullable_to_non_nullable
              as double?,
      locationLatLng:
          freezed == locationLatLng ? _value.locationLatLng : locationLatLng,
      triggeredAt: freezed == triggeredAt
          ? _value.triggeredAt
          : triggeredAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      sessionId: freezed == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$SosStateImpl implements _SosState {
  const _$SosStateImpl(
      {required this.status,
      this.countdownSeconds = 15,
      this.mlConfidence,
      this.locationLatLng,
      this.triggeredAt,
      this.sessionId});

  @override
  final SosStatus status;
  @override
  @JsonKey()
  final int countdownSeconds;
  @override
  final double? mlConfidence;
  @override
  final Object? locationLatLng;
  @override
  final DateTime? triggeredAt;
  @override
  final String? sessionId;

  @override
  String toString() {
    return 'SosState(status: $status, countdownSeconds: $countdownSeconds, mlConfidence: $mlConfidence, locationLatLng: $locationLatLng, triggeredAt: $triggeredAt, sessionId: $sessionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SosStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.countdownSeconds, countdownSeconds) ||
                other.countdownSeconds == countdownSeconds) &&
            (identical(other.mlConfidence, mlConfidence) ||
                other.mlConfidence == mlConfidence) &&
            const DeepCollectionEquality()
                .equals(other.locationLatLng, locationLatLng) &&
            (identical(other.triggeredAt, triggeredAt) ||
                other.triggeredAt == triggeredAt) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      countdownSeconds,
      mlConfidence,
      const DeepCollectionEquality().hash(locationLatLng),
      triggeredAt,
      sessionId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SosStateImplCopyWith<_$SosStateImpl> get copyWith =>
      __$$SosStateImplCopyWithImpl<_$SosStateImpl>(this, _$identity);
}

abstract class _SosState implements SosState {
  const factory _SosState(
      {required final SosStatus status,
      final int countdownSeconds,
      final double? mlConfidence,
      final Object? locationLatLng,
      final DateTime? triggeredAt,
      final String? sessionId}) = _$SosStateImpl;

  @override
  SosStatus get status;
  @override
  int get countdownSeconds;
  @override
  double? get mlConfidence;
  @override
  Object? get locationLatLng;
  @override
  DateTime? get triggeredAt;
  @override
  String? get sessionId;
  @override
  @JsonKey(ignore: true)
  _$$SosStateImplCopyWith<_$SosStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
