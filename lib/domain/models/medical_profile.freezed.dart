// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medical_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MedicalProfile _$MedicalProfileFromJson(Map<String, dynamic> json) {
  return _MedicalProfile.fromJson(json);
}

/// @nodoc
mixin _$MedicalProfile {
  String? get bloodType => throw _privateConstructorUsedError;
  String? get allergies => throw _privateConstructorUsedError;
  String? get medications => throw _privateConstructorUsedError;
  String? get emergencyNotes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MedicalProfileCopyWith<MedicalProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MedicalProfileCopyWith<$Res> {
  factory $MedicalProfileCopyWith(
          MedicalProfile value, $Res Function(MedicalProfile) then) =
      _$MedicalProfileCopyWithImpl<$Res, MedicalProfile>;
  @useResult
  $Res call(
      {String? bloodType,
      String? allergies,
      String? medications,
      String? emergencyNotes});
}

/// @nodoc
class _$MedicalProfileCopyWithImpl<$Res, $Val extends MedicalProfile>
    implements $MedicalProfileCopyWith<$Res> {
  _$MedicalProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bloodType = freezed,
    Object? allergies = freezed,
    Object? medications = freezed,
    Object? emergencyNotes = freezed,
  }) {
    return _then(_value.copyWith(
      bloodType: freezed == bloodType
          ? _value.bloodType
          : bloodType // ignore: cast_nullable_to_non_nullable
              as String?,
      allergies: freezed == allergies
          ? _value.allergies
          : allergies // ignore: cast_nullable_to_non_nullable
              as String?,
      medications: freezed == medications
          ? _value.medications
          : medications // ignore: cast_nullable_to_non_nullable
              as String?,
      emergencyNotes: freezed == emergencyNotes
          ? _value.emergencyNotes
          : emergencyNotes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MedicalProfileImplCopyWith<$Res>
    implements $MedicalProfileCopyWith<$Res> {
  factory _$$MedicalProfileImplCopyWith(_$MedicalProfileImpl value,
          $Res Function(_$MedicalProfileImpl) then) =
      __$$MedicalProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? bloodType,
      String? allergies,
      String? medications,
      String? emergencyNotes});
}

/// @nodoc
class __$$MedicalProfileImplCopyWithImpl<$Res>
    extends _$MedicalProfileCopyWithImpl<$Res, _$MedicalProfileImpl>
    implements _$$MedicalProfileImplCopyWith<$Res> {
  __$$MedicalProfileImplCopyWithImpl(
      _$MedicalProfileImpl _value, $Res Function(_$MedicalProfileImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? bloodType = freezed,
    Object? allergies = freezed,
    Object? medications = freezed,
    Object? emergencyNotes = freezed,
  }) {
    return _then(_$MedicalProfileImpl(
      bloodType: freezed == bloodType
          ? _value.bloodType
          : bloodType // ignore: cast_nullable_to_non_nullable
              as String?,
      allergies: freezed == allergies
          ? _value.allergies
          : allergies // ignore: cast_nullable_to_non_nullable
              as String?,
      medications: freezed == medications
          ? _value.medications
          : medications // ignore: cast_nullable_to_non_nullable
              as String?,
      emergencyNotes: freezed == emergencyNotes
          ? _value.emergencyNotes
          : emergencyNotes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MedicalProfileImpl implements _MedicalProfile {
  const _$MedicalProfileImpl(
      {this.bloodType, this.allergies, this.medications, this.emergencyNotes});

  factory _$MedicalProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$MedicalProfileImplFromJson(json);

  @override
  final String? bloodType;
  @override
  final String? allergies;
  @override
  final String? medications;
  @override
  final String? emergencyNotes;

  @override
  String toString() {
    return 'MedicalProfile(bloodType: $bloodType, allergies: $allergies, medications: $medications, emergencyNotes: $emergencyNotes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MedicalProfileImpl &&
            (identical(other.bloodType, bloodType) ||
                other.bloodType == bloodType) &&
            (identical(other.allergies, allergies) ||
                other.allergies == allergies) &&
            (identical(other.medications, medications) ||
                other.medications == medications) &&
            (identical(other.emergencyNotes, emergencyNotes) ||
                other.emergencyNotes == emergencyNotes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, bloodType, allergies, medications, emergencyNotes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MedicalProfileImplCopyWith<_$MedicalProfileImpl> get copyWith =>
      __$$MedicalProfileImplCopyWithImpl<_$MedicalProfileImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MedicalProfileImplToJson(
      this,
    );
  }
}

abstract class _MedicalProfile implements MedicalProfile {
  const factory _MedicalProfile(
      {final String? bloodType,
      final String? allergies,
      final String? medications,
      final String? emergencyNotes}) = _$MedicalProfileImpl;

  factory _MedicalProfile.fromJson(Map<String, dynamic> json) =
      _$MedicalProfileImpl.fromJson;

  @override
  String? get bloodType;
  @override
  String? get allergies;
  @override
  String? get medications;
  @override
  String? get emergencyNotes;
  @override
  @JsonKey(ignore: true)
  _$$MedicalProfileImplCopyWith<_$MedicalProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
