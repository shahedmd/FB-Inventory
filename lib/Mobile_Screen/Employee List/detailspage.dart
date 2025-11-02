import 'package:fair_bangla_inventory/Mobile_Screen/Employee%20List/addsalary.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:fair_bangla_inventory/employee_salarycontroller.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmployeeDetailsPage extends StatelessWidget {
  final Employee employee;
  final EmployeeSalarycontroller ctrl = Get.find();

  EmployeeDetailsPage({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText(employee.name, white, 20, FontWeight.w600),
        backgroundColor: colors,
        iconTheme: IconThemeData(color: white),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => Get.dialog(AddSalaryDialog(empId: employee.id)),
          ),
        ],
      ),
      body: Column(
        children: [
          ListTile(
            title: Text(employee.name),
            subtitle: Text('${employee.designation}\n${employee.address}'),
            isThreeLine: true,
            trailing: Text('Total: ৳${employee.salary.toStringAsFixed(2)}',style: TextStyle(color: colors),),
          ),
          Divider(),
          Expanded(
            child: StreamBuilder<List<Salary>>(
              stream: ctrl.streamSalaries(employee.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text('No employees found'));
                }
                final salaries = snapshot.data!;
                return ListView.builder(
                  itemCount: salaries.length,
                  itemBuilder: (ctx, i) {
                    final s = salaries[i];
                    return ListTile(
                      title: Text(
                        '${s.month} — ৳${s.total.toStringAsFixed(2)}',
                        style: TextStyle(color: colors),
                      ),
                      subtitle: Text(
                        'Basic: ${s.basic}, TDA: ${s.tda}, Bonus: ${s.bonus}',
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
