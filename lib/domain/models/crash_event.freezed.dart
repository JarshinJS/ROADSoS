// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'crash_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CrashEvent {
  double get probability => throw _privateConstructorUsedError;
  DateTime get detectedAt => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CrashEventCopyWith<CrashEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CrashEventCopyWith<$Res> {
  factory $CrashEventCopyWith(
          CrashEvent value, $Res Function(CrashEvent) then) =
      _$CrashEventCopyWithImpl<$Res, CrashEvent>;
  @useResult
  $Res call({double probability, DateTime detectedAt, String source});
}

/// @nodoc
class _$CrashEventCopyWithImpl<$Res, $Val extends CrashEvent>
    implements $CrashEventCopyWith<$Res> {
  _$CrashEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? probability = null,
    Object? detectedAt = null,
    Object? source = null,
  }) {
    return _then(_value.copyWith(
      probability: null == probability
          ? _value.probability
          : probability // ignore: cast_nullable_to_non_nullable
              as double,
      detectedAt: null == detectedAt
          ? _value.detectedAt
          : detectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CrashEventImplCopyWith<$Res>
    implements $CrashEventCopyWith<$Res> {
  factory _$$CrashEventImplCopyWith(
          _$CrashEventImpl value, $Res Function(_$CrashEventImpl) then) =
      __$$CrashEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double probability, DateTime detectedAt, String source});
}

/// @nodoc
class __$$CrashEventImplCopyWithImpl<$Res>
    extends _$CrashEventCopyWithImpl<$Res, _$CrashEventImpl>
    implements _$$CrashEventImplCopyWith<$Res> {
  __$$CrashEventImplCopyWithImpl(
      _$CrashEventImpl _value, $Res Function(_$CrashEventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? probability = null,
    Object? detectedAt = null,
    Object? source = null,
  }) {
    return _then(_$CrashEventImpl(
      probability: null == probability
          ? _value.probability
          : probability // ignore: cast_nullable_to_non_nullable
              as double,
      detectedAt: null == detectedAt
          ? _value.detectedAt
          : detectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$CrashEventImpl implements _CrashEvent {
  const _$CrashEventImpl(
      {required this.probability,
      required this.detectedAt,
      required this.source});

  @override
  final double probability;
  @override
  final DateTime detectedAt;
  @override
  final String source;

  @override
  String toString() {
    return 'CrashEvent(probability: $probability, detectedAt: $detectedAt, source: $source)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CrashEventImpl &&
            (identical(other.probability, probability) ||
                other.probability == probability) &&
            (identical(other.detectedAt, detectedAt) ||
                other.detectedAt == detectedAt) &&
            (identical(other.source, source) || other.source == source));
  }

  @override
  int get hashCode => Object.hash(runtimeType, probability, detectedAt, source);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CrashEventImplCopyWith<_$CrashEventImpl> get copyWith =>
      __$$CrashEventImplCopyWithImpl<_$CrashEventImpl>(this, _$identity);
}

abstract class _CrashEvent implements CrashEvent {
  const factory _CrashEvent(
      {required final double probability,
      required final DateTime detectedAt,
      required final String source}) = _$CrashEventImpl;

  @override
  double get probability;
  @override
  DateTime get detectedAt;
  @override
  String get source;
  @override
  @JsonKey(ignore: true)
  _$$CrashEventImplCopyWith<_$CrashEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
