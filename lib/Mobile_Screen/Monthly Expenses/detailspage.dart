 // ignore_for_file: must_be_immutable

 import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/dailyexpensecontroller.dart';
import 'package:fair_bangla_inventory/expensesmodel.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';




 class MonthyDetailsExpense extends StatelessWidget {

  String id;
   MonthyDetailsExpense({super.key, required this.id});

      final ExpensesController ctrl = Get.put(ExpensesController());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: customText('Daily Expenses ($id)', white, 24, FontWeight.bold),
      backgroundColor: colors, iconTheme: IconThemeData(color: white), centerTitle: true,),
      
      body: StreamBuilder<List<Expensesmodel>>(
        stream: ctrl.getExpenses(id),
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
                "Total: ৳${total.toStringAsFixed(2)}", colors, 24, FontWeight.bold
              ),
              SizedBox(height: 20.h,)
            ],
          );
        },
      ),
    );
  }
}