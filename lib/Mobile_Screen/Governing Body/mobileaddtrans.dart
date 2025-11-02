// pages/dialogs/add_transaction_dialog.dart
import 'package:fair_bangla_inventory/gb_transcationcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddTransactionDialog extends StatefulWidget {
  final String? defaultGbId;
  const AddTransactionDialog({super.key, this.defaultGbId});

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  final _formKey = GlobalKey<FormState>();
  String gbId = '';
  String type = 'credit';
  final amountCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  final GbController ctrl = Get.find();

  @override
  void initState() {
    super.initState();
    gbId = widget.defaultGbId ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Transaction'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              if (gbId.isEmpty) ...[
               
                TextFormField(
                  decoration: const InputDecoration(labelText: 'GB ID (enter manually)'),
                  onChanged: (v) => gbId = v.trim(),
                  validator: (v) => v!.isEmpty ? 'GB required' : null,
                ),
              ] else
                Text('Member: $gbId'),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: type,
                items: const [
                  DropdownMenuItem(value: 'credit', child: Text('Credit (company pays GB)')),
                  DropdownMenuItem(value: 'debit', child: Text('Debit (GB pays company)')),
                ],
                onChanged: (v) => setState(() => type = v!),
                decoration: const InputDecoration(labelText: 'Type'),
              ),
              TextFormField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Amount'),
                validator: (v) => v == null || v.isEmpty ? 'Amount required' : null,
              ),
              TextFormField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description')),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;
            final amount = double.tryParse(amountCtrl.text.trim()) ?? 0;
            await ctrl.addTransaction(gbId: gbId, type: type, amount: amount, description: descCtrl.text.trim());
            Get.back();
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
