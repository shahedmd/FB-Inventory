import 'package:fair_bangla_inventory/Mobile_Screen/Monthly%20Expenses/detailspage.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/dailyexpensecontroller.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MonthlyExpensesPage extends StatelessWidget {
  MonthlyExpensesPage({super.key});

  final ExpensesController ctrl = Get.put(ExpensesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText('Monthly Expenses', white, 24, FontWeight.bold),
        centerTitle: true,
        backgroundColor: colors,
        iconTheme: IconThemeData(color: white),
      ),
      body: StreamBuilder<List<Map<String, dynamic>>>(
        stream: ctrl.streamMonthlyExpenses(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final monthlyData = snapshot.data!;
          if (monthlyData.isEmpty) {
            return const Center(child: Text('No expenses found'));
          }

          return ListView.builder(
            itemCount: monthlyData.length,
            itemBuilder: (context, i) {
              final m = monthlyData[i];
              return InkWell(
                onTap: () => Get.to(() => MonthyDetailsExpense(id: m["month"])),
                child: ListTile(
                  title: Text(m['month']),
                  trailing: Text('৳${m['total'].toStringAsFixed(2)}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
