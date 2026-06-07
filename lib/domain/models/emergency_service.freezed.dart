// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'emergency_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EmergencyService {
  String get id => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get hours => throw _privateConstructorUsedError;
  double? get distanceKm => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EmergencyServiceCopyWith<EmergencyService> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmergencyServiceCopyWith<$Res> {
  factory $EmergencyServiceCopyWith(
          EmergencyService value, $Res Function(EmergencyService) then) =
      _$EmergencyServiceCopyWithImpl<$Res, EmergencyService>;
  @useResult
  $Res call(
      {String id,
      String category,
      String name,
      double lat,
      double lng,
      String? address,
      String? phone,
      String? hours,
      double? distanceKm});
}

/// @nodoc
class _$EmergencyServiceCopyWithImpl<$Res, $Val extends EmergencyService>
    implements $EmergencyServiceCopyWith<$Res> {
  _$EmergencyServiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? name = null,
    Object? lat = null,
    Object? lng = null,
    Object? address = freezed,
    Object? phone = freezed,
    Object? hours = freezed,
    Object? distanceKm = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      hours: freezed == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceKm: freezed == distanceKm
          ? _value.distanceKm
          : distanceKm // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EmergencyServiceImplCopyWith<$Res>
    implements $EmergencyServiceCopyWith<$Res> {
  factory _$$EmergencyServiceImplCopyWith(_$EmergencyServiceImpl value,
          $Res Function(_$EmergencyServiceImpl) then) =
      __$$EmergencyServiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String category,
      String name,
      double lat,
      double lng,
      String? address,
      String? phone,
      String? hours,
      double? distanceKm});
}

/// @nodoc
class __$$EmergencyServiceImplCopyWithImpl<$Res>
    extends _$EmergencyServiceCopyWithImpl<$Res, _$EmergencyServiceImpl>
    implements _$$EmergencyServiceImplCopyWith<$Res> {
  __$$EmergencyServiceImplCopyWithImpl(_$EmergencyServiceImpl _value,
      $Res Function(_$EmergencyServiceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? name = null,
    Object? lat = null,
    Object? lng = null,
    Object? address = freezed,
    Object? phone = freezed,
    Object? hours = freezed,
    Object? distanceKm = freezed,
  }) {
    return _then(_$EmergencyServiceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      hours: freezed == hours
          ? _value.hours
          : hours // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceKm: freezed == distanceKm
          ? _value.distanceKm
          : distanceKm // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc

class _$EmergencyServiceImpl implements _EmergencyService {
  const _$EmergencyServiceImpl(
      {required this.id,
      required this.category,
      required this.name,
      required this.lat,
      required this.lng,
      this.address,
      this.phone,
      this.hours,
      this.distanceKm});

  @override
  final String id;
  @override
  final String category;
  @override
  final String name;
  @override
  final double lat;
  @override
  final double lng;
  @override
  final String? address;
  @override
  final String? phone;
  @override
  final String? hours;
  @override
  final double? distanceKm;

  @override
  String toString() {
    return 'EmergencyService(id: $id, category: $category, name: $name, lat: $lat, lng: $lng, address: $address, phone: $phone, hours: $hours, distanceKm: $distanceKm)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmergencyServiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.hours, hours) || other.hours == hours) &&
            (identical(other.distanceKm, distanceKm) ||
                other.distanceKm == distanceKm));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, category, name, lat, lng,
      address, phone, hours, distanceKm);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmergencyServiceImplCopyWith<_$EmergencyServiceImpl> get copyWith =>
      __$$EmergencyServiceImplCopyWithImpl<_$EmergencyServiceImpl>(
          this, _$identity);
}

abstract class _EmergencyService implements EmergencyService {
  const factory _EmergencyService(
      {required final String id,
      required final String category,
      required final String name,
      required final double lat,
      required final double lng,
      final String? address,
      final String? phone,
      final String? hours,
      final double? distanceKm}) = _$EmergencyServiceImpl;

  @override
  String get id;
  @override
  String get category;
  @override
  String get name;
  @override
  double get lat;
  @override
  double get lng;
  @override
  String? get address;
  @override
  String? get phone;
  @override
  String? get hours;
  @override
  double? get distanceKm;
  @override
  @JsonKey(ignore: true)
  _$$EmergencyServiceImplCopyWith<_$EmergencyServiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
