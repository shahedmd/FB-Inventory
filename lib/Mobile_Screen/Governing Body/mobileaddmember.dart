// pages/dialogs/add_member_dialog.dart
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/gb_transcationcontroller.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddMemberDialog extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final designationCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  final GbController ctrl = Get.find();

  AddMemberDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title:  customText('Add GB Member', colors, 12, FontWeight.bold ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name'), validator: (v) => v!.isEmpty ? 'Required' : null),
              TextFormField(controller: designationCtrl, decoration: const InputDecoration(labelText: 'Designation')),
              TextFormField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone')),
              TextFormField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
              TextFormField(controller: addressCtrl, decoration: const InputDecoration(labelText: 'Address')),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;
            await ctrl.addMember(
              name: nameCtrl.text.trim(),
              designation: designationCtrl.text.trim(),
              phone: phoneCtrl.text.trim(),
              email: emailCtrl.text.trim(),
              address: addressCtrl.text.trim(),
            );
            Get.back();
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
