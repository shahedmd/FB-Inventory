import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:fair_bangla_inventory/gb_transcationcontroller.dart';

class UpdateMemberDialog extends StatelessWidget {
  final GbMember member;
  final GbController ctrl = Get.find();

  final nameCtrl = TextEditingController();
  final designationCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  UpdateMemberDialog({super.key, required this.member}) {
    nameCtrl.text = member.name;
    designationCtrl.text = member.designation;
    phoneCtrl.text = member.phone;
    emailCtrl.text = member.email;
    addressCtrl.text = member.address;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      insetPadding: EdgeInsets.all(20.w),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Update Member Info',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
              SizedBox(height: 16.h),

              _buildTextField('Full Name', nameCtrl, Icons.person),
              _buildTextField('Designation', designationCtrl, Icons.badge),
              _buildTextField('Phone', phoneCtrl, Icons.phone, keyboardType: TextInputType.phone),
              _buildTextField('Email', emailCtrl, Icons.email, keyboardType: TextInputType.emailAddress),
              _buildTextField('Address', addressCtrl, Icons.location_on),

              SizedBox(height: 24.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(120.w, 40.h),
                      side: const BorderSide(color: Colors.grey),
                    ),
                    child: Text('Cancel', style: TextStyle(fontSize: 14.sp)),
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await ctrl.updateMember(member.id, {
                        'name': nameCtrl.text.trim(),
                        'designation': designationCtrl.text.trim(),
                        'phone': phoneCtrl.text.trim(),
                        'email': emailCtrl.text.trim(),
                        'address': addressCtrl.text.trim(),
                      });
                      Get.back();
                      Get.snackbar(
                        '✅ Updated',
                        '${member.name} updated successfully',
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.green.shade100,
                        colorText: Colors.black87,
                        duration: const Duration(seconds: 2),
                      );
                    },
                    icon: const Icon(Icons.save),
                    label: Text('Save Changes', style: TextStyle(fontSize: 14.sp)),
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(150.w, 45.h),
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon,
      {TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blueGrey),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
          contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
        ),
      ),
    );
  }
}
