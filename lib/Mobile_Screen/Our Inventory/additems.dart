import 'package:fair_bangla_inventory/firestorequery.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddItems extends StatelessWidget {
  final Firestorequery ctrl = Get.find();

  final TextEditingController catagory = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController purchase = TextEditingController();
  final TextEditingController sell = TextEditingController();
  final TextEditingController stock = TextEditingController();
  final TextEditingController unit = TextEditingController();

  AddItems({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Salary'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: catagory,
              decoration: InputDecoration(labelText: 'Category'),
            ),
            TextField(
              controller: name,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: purchase,
              decoration: InputDecoration(labelText: 'Purchase'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: sell,
              decoration: InputDecoration(labelText: 'Sell'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: stock,
              decoration: InputDecoration(labelText: 'Stock'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: unit,
              decoration: InputDecoration(labelText: 'Unit'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            final category = catagory.text.trim();
            final namefeild = name.text.trim();
            final purchasefeild = double.tryParse(purchase.text.trim()) ?? 0;
            final stockfeild = double.tryParse(stock.text.trim()) ?? 0;
            final sellfeild = double.tryParse(sell.text.trim()) ?? 0;
            final unitfeild = unit.text.trim();

            // Add a loading indicator
            Get.dialog(
              Center(child: CircularProgressIndicator()),
              barrierDismissible: false,
            );

            final success = await ctrl.addItems(
              category,
              namefeild,
              purchasefeild,
              sellfeild,
              stockfeild,
              unitfeild,
            );

            Get.back(); // close loading indicator

            if (success) {
              Get.back(); // close dialog
              Get.snackbar(
                'Success',
                'Item added successfully!',
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            } else {
              Get.snackbar(
                'Error',
                'Failed to add item. Check console logs.',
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
