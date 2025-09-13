import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/app/data/models/enums.dart';

part 'member.freezed.dart';
part 'member.g.dart';

@freezed
class Member with _$Member {
  const factory Member({
    required int id,
    required int userId,
    String? profileImageUrl,
    @Default(MemberRole.staff) MemberRole memberRole,
    required int shopId,
    required int organizationId,
    required String authenticationEmail,
    required String password,
    required String code,
  }) = _Member;

  factory Member.fromJson(Map<String, dynamic> json) => _$MemberFromJson(json);
}
