import 'package:fair_bangla_inventory/dailyexpensecontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';


class AddExpenseDialog extends StatefulWidget {
  const AddExpenseDialog({super.key});

  @override
  State<AddExpenseDialog> createState() => _AddExpenseDialogState();
}

class _AddExpenseDialogState extends State<AddExpenseDialog> {
  final ExpensesController ctrl = Get.find();

  final TextEditingController descCtrl = TextEditingController();
  final TextEditingController amountCtrl = TextEditingController();
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Daily Expense'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: amountCtrl,
              decoration: const InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Date: ${DateFormat('yyyy-MM-dd').format(selectedDate)}'),
                TextButton(
                  child: const Text('Pick Date'),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() => selectedDate = picked);
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          child: const Text('Add'),
          onPressed: () async {
            final desc = descCtrl.text.trim();
            final amount = double.tryParse(amountCtrl.text.trim()) ?? 0;

            if (desc.isEmpty || amount <= 0) {
              Get.snackbar(
                'Invalid Input',
                'Please enter valid description and amount.',
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
              return;
            }

            // Show loading spinner
            Get.dialog(
              const Center(child: CircularProgressIndicator()),
              barrierDismissible: false,
            );

            try {
              await ctrl.addExpense(
                description: desc,
                amount: amount,
                date: selectedDate,
              );
              Get.back(); // close loading
              Get.back(); // close dialog
              Get.snackbar(
                'Success',
                'Expense added successfully!',
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            } catch (e) {
              Get.back();
              Get.snackbar(
                'Error',
                'Failed to add expense: $e',
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            }
          },
        ),
      ],
    );
  }
}
