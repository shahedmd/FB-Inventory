// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:get/get.dart';

class EmployeeSalarycontroller extends GetxController {
  final FirebaseFirestore database = FirebaseFirestore.instance;

  CollectionReference get employeeref => database.collection('Employee');

  Stream<List<Employee>> streamEmployees() {
    return employeeref.snapshots().map((snap) {
      print('🔹 Got ${snap.docs.length} employees');
      return snap.docs.map((d) => Employee.fromFirestore(d)).toList();
    });
  }

  Stream<List<Salary>> streamSalaries(String empId) {
    return employeeref
        .doc(empId)
        .collection("Salary's")
        .orderBy('month', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => Salary.fromFirestore(d)).toList());
  }

  Future<bool> addSalary({
    required String empId,
    required String month,
    required double basic,
    required double tda,
    required double bonus,
  }) async {
    final total = basic + tda + bonus;
    final newSalaryRef = employeeref.doc(empId).collection("Salary's").doc();

    final empDocRef = employeeref.doc(empId);

    double currentTotal = 0;

    try {
      await database.runTransaction((tx) async {
        final empSnap = await tx.get(empDocRef);

        tx.set(newSalaryRef, {
          'month': month,
          'basic': basic,
          'tda': tda,
          'bonus': bonus,
          'total': total,
        });

        if (empSnap.exists) {
          final data = empSnap.data() as Map<String, dynamic>;
          if (data.containsKey('total')) {
            final value = data['total'];
            currentTotal =
                (value is int) ? value.toDouble() : (value as double);
          }
        }

        tx.update(empDocRef, {'total': currentTotal + total});
      });

      print('✅ Salary added for employee $empId');
      return true;
    } catch (e) {
      print('❌ Failed to add salary: $e');
      return false;
    }
  }

  Future<void> updateEmployee(
    String empId,
    Map<String, dynamic> updates,
  ) async {
    await employeeref.doc(empId).update(updates);
  }

  Future<void> deleteEmployee(
    String empId, {
    bool deleteSalaries = false,
  }) async {
    final batch = database.batch();
    batch.delete(employeeref.doc(empId));

    if (deleteSalaries) {
      final salaries =
          await employeeref.doc(empId).collection("Salary's").get();
      for (var doc in salaries.docs) {
        batch.delete(doc.reference);
      }
    }
    await batch.commit();
  }
}
