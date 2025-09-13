import 'package:get/get.dart';
import 'package:myapp/app/data/models/member.dart';

class StaffController extends GetxController {
  final members = <Member>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchMembers();
  }

  void fetchMembers() {
    // TODO: Implement API call to fetch members
    members.assignAll([
      Member(id: '1', name: 'John Doe', email: 'john.doe@example.com', role: 'Admin'),
      Member(id: '2', name: 'Jane Smith', email: 'jane.smith@example.com', role: 'Staff'),
    ]);
  }

  void addMember(Member member) {
    // TODO: Implement API call to add member
    members.add(member);
  }

  void updateMember(Member member) {
    // TODO: Implement API call to update member
    final index = members.indexWhere((m) => m.id == member.id);
    if (index != -1) {
      members[index] = member;
    }
  }

  void deleteMember(String id) {
    // TODO: Implement API call to delete member
    members.removeWhere((m) => m.id == id);
  }
}
