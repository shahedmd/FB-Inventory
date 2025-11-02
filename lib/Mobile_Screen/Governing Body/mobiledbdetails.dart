// pages/gb_details_page.dart
import 'package:fair_bangla_inventory/Mobile_Screen/Governing%20Body/mobileaddtrans.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:fair_bangla_inventory/gb_transcationcontroller.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class GbDetailsPage extends StatelessWidget {
  final GbMember member;
  final GbController ctrl = Get.find();

  GbDetailsPage({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText(member.name, white, 25, FontWeight.bold),
        centerTitle: true,
        backgroundColor: colors,
        iconTheme: IconThemeData(color: white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Get.dialog(AddTransactionDialog(defaultGbId: member.id)),
          )
        ],
      ),
      body: Column(
        children: [
          ListTile(
            title: Text(member.designation),
            trailing: Text('Balance: ৳${member.totalBalance.toStringAsFixed(2)}',
                style: TextStyle(color: member.totalBalance >= 0 ? Colors.green : Colors.red)),
          ),
          const Divider(),
          Expanded(
            child: StreamBuilder<List<GbTransaction>>(
              stream: ctrl.streamTransactions(member.id),
              builder: (context, snap) {
                if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                final txns = snap.data!;
                if (txns.isEmpty) return const Center(child: Text('No transactions yet'));
                return ListView.builder(
                  itemCount: txns.length,
                  itemBuilder: (ctx, i) {
                    final t = txns[i];
                    return ListTile(
                      leading: Icon(t.type == 'credit' ? Icons.arrow_upward : Icons.arrow_downward,
                          color: t.type == 'credit' ? Colors.green : Colors.red),
                      title: Text('৳${t.amount.toStringAsFixed(2)}'),
                      subtitle: Text(t.description),
                      trailing: Text(
                        (t.date.toDate()).toLocal().toString().split(' ')[0],
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
