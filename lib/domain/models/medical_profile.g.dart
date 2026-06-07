// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MedicalProfileImpl _$$MedicalProfileImplFromJson(Map<String, dynamic> json) =>
    _$MedicalProfileImpl(
      bloodType: json['bloodType'] as String?,
      allergies: json['allergies'] as String?,
      medications: json['medications'] as String?,
      emergencyNotes: json['emergencyNotes'] as String?,
    );

Map<String, dynamic> _$$MedicalProfileImplToJson(
        _$MedicalProfileImpl instance) =>
    <String, dynamic>{
      'bloodType': instance.bloodType,
      'allergies': instance.allergies,
      'medications': instance.medications,
      'emergencyNotes': instance.emergencyNotes,
    };
