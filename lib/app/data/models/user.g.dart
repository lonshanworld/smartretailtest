// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  address: json['address'] as String?,
  city: json['city'] as String?,
  country: json['country'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  dialCode: json['dialCode'] as String?,
  email: json['email'] as String,
  gender:
      $enumDecodeNullable(_$GenderEnumMap, json['gender']) ??
      Gender.unspecified,
  activateStatus:
      $enumDecodeNullable(_$ActivateStatusEnumMap, json['activateStatus']) ??
      ActivateStatus.activated,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  deletedAt: json['deletedAt'] == null
      ? null
      : DateTime.parse(json['deletedAt'] as String),
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'city': instance.city,
      'country': instance.country,
      'phoneNumber': instance.phoneNumber,
      'dialCode': instance.dialCode,
      'email': instance.email,
      'gender': _$GenderEnumMap[instance.gender]!,
      'activateStatus': _$ActivateStatusEnumMap[instance.activateStatus]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.others: 'others',
  Gender.unspecified: 'unspecified',
};

const _$ActivateStatusEnumMap = {
  ActivateStatus.activated: 'activated',
  ActivateStatus.deactivated: 'deactivated',
};
