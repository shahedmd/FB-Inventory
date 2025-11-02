import 'package:fair_bangla_inventory/Mobile_Screen/Employee%20List/detailspage.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:fair_bangla_inventory/employee_salarycontroller.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EmployeeListPage extends StatelessWidget {
  EmployeeListPage({super.key});
  final EmployeeSalarycontroller ctrl = Get.put(EmployeeSalarycontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText('Employee List', white, 24, FontWeight.bold),
        backgroundColor: colors,
        centerTitle: true,
        iconTheme: IconThemeData(color: white),
      ),
      body: StreamBuilder<List<Employee>>(
        stream: ctrl.streamEmployees(),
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

          final employees = snapshot.data!;
          return ListView.builder(
            itemCount: employees.length,
            itemBuilder: (ctx, i) {
              final e = employees[i];
              return ListTile(
                title: Text(e.name),
                subtitle: Text(e.designation),
                trailing: Text(
                  '৳${e.salary.toStringAsFixed(2)}',
                  style: TextStyle(color: colors),
                ),
                onTap: () => Get.to(() => EmployeeDetailsPage(employee: e)),
              );
            },
          );
        },
      ),
    );
  }
}
