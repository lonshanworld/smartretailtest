import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/app/data/models/enums.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id,
    required String name,
    String? address,
    String? city,
    String? country,
    String? phoneNumber,
    String? dialCode,
    required String email,
    @Default(Gender.unspecified) Gender gender,
    @Default(ActivateStatus.activated) ActivateStatus activateStatus,
    required DateTime createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
