import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/member.dart';
import 'package:myapp/app/modules/staff/staff_controller.dart';

class StaffScreen extends GetView<StaffController> {
  const StaffScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Management'),
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.members.length,
          itemBuilder: (context, index) {
            final member = controller.members[index];
            return ListTile(
              title: Text(member.name),
              subtitle: Text(member.email),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(member.role),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _showAddEditMemberDialog(member: member),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _showDeleteMemberDialog(member.id),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEditMemberDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddEditMemberDialog({Member? member}) {
    final isEditing = member != null;
    final nameController = TextEditingController(text: isEditing ? member.name : '');
    final emailController = TextEditingController(text: isEditing ? member.email : '');
    final roleController = TextEditingController(text: isEditing ? member.role : '');

    Get.dialog(
      AlertDialog(
        title: Text(isEditing ? 'Edit Member' : 'Add Member'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(labelText: 'Role'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final newMember = Member(
                id: isEditing ? member.id : DateTime.now().toString(),
                name: nameController.text,
                email: emailController.text,
                role: roleController.text,
              );
              if (isEditing) {
                controller.updateMember(newMember);
              } else {
                controller.addMember(newMember);
              }
              Get.back();
            },
            child: Text(isEditing ? 'Update' : 'Add'),
          ),
        ],
      ),
    );
  }

  void _showDeleteMemberDialog(String id) {
    Get.dialog(
      AlertDialog(
        title: const Text('Delete Member'),
        content: const Text('Are you sure you want to delete this member?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              controller.deleteMember(id);
              Get.back();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
