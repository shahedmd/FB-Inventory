import 'package:fair_bangla_inventory/employee_salarycontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSalaryDialog extends StatelessWidget {
  final String empId;
  final EmployeeSalarycontroller ctrl = Get.find();

  final TextEditingController monthCtrl = TextEditingController();
  final TextEditingController basicCtrl = TextEditingController();
  final TextEditingController tdaCtrl = TextEditingController();
  final TextEditingController bonusCtrl = TextEditingController();

  AddSalaryDialog({super.key, required this.empId});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Salary'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: monthCtrl, decoration: InputDecoration(labelText: 'Month')),
            TextField(controller: basicCtrl, decoration: InputDecoration(labelText: 'Basic'), keyboardType: TextInputType.number),
            TextField(controller: tdaCtrl, decoration: InputDecoration(labelText: 'TDA'), keyboardType: TextInputType.number),
            TextField(controller: bonusCtrl, decoration: InputDecoration(labelText: 'Bonus'), keyboardType: TextInputType.number),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: Text('Cancel'),
        ),
        ElevatedButton(
  onPressed: () async {
    final month = monthCtrl.text.trim();
    final basic = double.tryParse(basicCtrl.text.trim()) ?? 0;
    final tda = double.tryParse(tdaCtrl.text.trim()) ?? 0;
    final bonus = double.tryParse(bonusCtrl.text.trim()) ?? 0;

    // Add a loading indicator
    Get.dialog(
      Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    final success = await ctrl.addSalary(
      empId: empId,
      month: month,
      basic: basic,
      tda: tda,
      bonus: bonus,
    );

    Get.back(); // close loading indicator

    if (success) {
      Get.back(); // close dialog
      Get.snackbar(
        'Success',
        'Salary added successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'Error',
        'Failed to add salary. Check console logs.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  },
  child: Text('Add'),
),

      ],
    );
  }
}
