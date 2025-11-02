// pages/governing_body_page.dart
import 'package:fair_bangla_inventory/Mobile_Screen/Governing%20Body/mobileaddmember.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/Governing%20Body/mobileaddtrans.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/Governing%20Body/mobiledbdetails.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/Governing%20Body/mobileupdatmember.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:fair_bangla_inventory/gb_transcationcontroller.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GoverningBodyPage extends StatelessWidget {
  final GbController ctrl = Get.put(GbController());

  GoverningBodyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors,
        title: customText("Govering Body", white, 24, FontWeight.bold),
        iconTheme: IconThemeData(color: white),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Member',
            onPressed: () => Get.dialog(AddMemberDialog()),
          ),
          IconButton(
            icon: const Icon(Icons.payments),
            tooltip: 'Add Transaction',
            onPressed: () => Get.dialog(AddTransactionDialog()),
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: FutureBuilder<Map<String, double>>(
                future: ctrl.fetchSummary(),
                builder: (context, snap) {
                  if (!snap.hasData) return const CircularProgressIndicator();
                  final data = snap.data!;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            'Company Owes: ৳${data['companyOwes']!.toStringAsFixed(2)}',
                          ),
                        ),
                      ),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            'Company Receives: ৳${data['companyReceives']!.toStringAsFixed(2)}',
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          Expanded(
            child: StreamBuilder<List<GbMember>>(
              stream: ctrl.streamMembers(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final members = snapshot.data ?? [];
                if (members.isEmpty) {
                  return const Center(child: Text('No members yet'));
                }

                return ListView.builder(
                  itemCount: members.length,
                  itemBuilder: (context, i) {
                    final m = members[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: ListTile(
                        title: Text(m.name),
                        subtitle: Text(m.designation),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '৳${m.totalBalance.toStringAsFixed(2)}',
                              style: TextStyle(
                                color:
                                    m.totalBalance >= 0
                                        ? Colors.green
                                        : Colors.red,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                Get.dialog(UpdateMemberDialog(member: m));
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                final confirm = await Get.defaultDialog<bool>(
                                  title: 'Delete Member?',
                                  middleText:
                                      'Are you sure you want to delete ${m.name}?',
                                  textConfirm: 'Yes',
                                  textCancel: 'No',
                                  onConfirm: () => Get.back(result: true),
                                  onCancel: () => Get.back(result: false),
                                );
                                if (confirm == true) {
                                  await ctrl.deleteMember(m.id, deleteTransactions: true);
                                  Get.snackbar(
                                    'Deleted',
                                    '${m.name} removed successfully',
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                        onTap: () => Get.to(() => GbDetailsPage(member: m)),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
