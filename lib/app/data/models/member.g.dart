// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MemberImpl _$$MemberImplFromJson(Map<String, dynamic> json) => _$MemberImpl(
  id: (json['id'] as num).toInt(),
  userId: (json['userId'] as num).toInt(),
  profileImageUrl: json['profileImageUrl'] as String?,
  memberRole:
      $enumDecodeNullable(_$MemberRoleEnumMap, json['memberRole']) ??
      MemberRole.staff,
  shopId: (json['shopId'] as num).toInt(),
  organizationId: (json['organizationId'] as num).toInt(),
  authenticationEmail: json['authenticationEmail'] as String,
  password: json['password'] as String,
  code: json['code'] as String,
);

Map<String, dynamic> _$$MemberImplToJson(_$MemberImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'profileImageUrl': instance.profileImageUrl,
      'memberRole': _$MemberRoleEnumMap[instance.memberRole]!,
      'shopId': instance.shopId,
      'organizationId': instance.organizationId,
      'authenticationEmail': instance.authenticationEmail,
      'password': instance.password,
      'code': instance.code,
    };

const _$MemberRoleEnumMap = {
  MemberRole.staff: 'staff',
  MemberRole.admin: 'admin',
  MemberRole.owner: 'owner',
};
