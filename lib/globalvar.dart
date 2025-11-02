import 'package:fair_bangla_inventory/Mobile_Screen/Daily%20Expenses/expenses.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/Employee%20List/employeelist.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/Governing%20Body/mobilegbpage.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/Monthly%20Expenses/monthyexpenses.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/Our%20Inventory/ourinventory.dart';
import 'package:flutter/material.dart';

final colors = Color.fromARGB(255, 209, 3, 86);
final white = Colors.white;
final greyblack = const Color.fromARGB(255, 31, 30, 30);
final scaffoldbgColour = const  Color.fromARGB(255, 236, 236, 236);



final List<Map<String, dynamic>> homepageItems = [
  {"title": "Governing Body", "icon": Icons.people_alt, "color": Colors.teal, "page" :   GoverningBodyPage()},
  {
    "title": "Employee List",
    "icon": Icons.person_pin,
    "color": Colors.deepPurple,
    "page" :   EmployeeListPage()
  },
  {
    "title": "Daily Expenses",
    "icon": Icons.money_off,
    "color": Colors.redAccent,
        "page" :   DailyExpensePage()

  },
  {
    "title": "Monthly Expenses",
    "icon": Icons.trending_down,
    "color": Colors.orange,
            "page" :   MonthlyExpensesPage()

  },
  {
    "title": "Our Inventory",
    "icon": Icons.inventory_2_rounded,
    "color": Colors.indigo,
    "page" : OurInventoryPage()
  },

  {
    "title": "On Going Project",
    "icon": Icons.work_history,
    "color": Colors.brown,
  },
  {
    "title": "Future Project",
    "icon": Icons.auto_graph,
    "color": Colors.pinkAccent,
  },
  {
    "title": "Tender Submitted",
    "icon": Icons.description,
    "color": Colors.cyan,
  },
  {
    "title": "Cash",
    "icon": Icons.account_balance_wallet,
    "color": Colors.lightGreen,
  },
  {
    "title": "Profit",
    "icon": Icons.arrow_upward,
    "color": Colors.deepOrangeAccent,
  },
  {"title": "Loss", "icon": Icons.arrow_downward, "color": Colors.grey},
];
