import 'package:fair_bangla_inventory/Mobile_Screen/Daily%20Expenses/addexpenses.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/dailyexpensecontroller.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fair_bangla_inventory/expensesmodel.dart';

class DailyExpensePage extends StatelessWidget {
  final ExpensesController ctrl = Get.put(ExpensesController());
  final String monthKey = "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}";

   DailyExpensePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: customText('Daily Expenses ($monthKey)', white, 24, FontWeight.bold),
      backgroundColor: colors, centerTitle: true, iconTheme: IconThemeData(color: white),),
    
      floatingActionButton: FloatingActionButton(
        backgroundColor: colors,
        onPressed: () => Get.dialog(AddExpenseDialog()),
        child: Icon(Icons.add),
      ),
      body: StreamBuilder<List<Expensesmodel>>(
        stream: ctrl.getExpenses(monthKey),
        builder: (context, snap) {
          if (!snap.hasData) return Center(child: CircularProgressIndicator());
          final data = snap.data!;
          if (data.isEmpty) return Center(child: Text('No expenses yet'));

          double total = data.fold(0, (sum, e) => sum + e.amount);

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (ctx, i) {
                    final e = data[i];
                    return ListTile(
                      title: Text(e.description),
                      subtitle: Text(e.datetime.toString().split(' ')[0]),
                      trailing: Text("৳${e.amount.toStringAsFixed(2)}"),
                    );
                  },
                ),
              ),
              customText(
                "Total: ৳${total.toStringAsFixed(2)}",
                colors, 24, FontWeight.bold
              ),
              SizedBox(height: 20.h,)
            ],
          );
        },
      ),
    );
  }
}
