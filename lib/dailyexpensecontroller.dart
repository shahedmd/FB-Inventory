import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'expensesmodel.dart';


class ExpensesController extends GetxController{

  final database = FirebaseFirestore.instance;
  final expenseRef = FirebaseFirestore.instance.collection("DailyExpenses");

  Stream<List<Expensesmodel>> getExpenses (String monthKey){
    return expenseRef.doc(monthKey).collection('entries')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snap) => 
            snap.docs.map((d) => Expensesmodel.fromFirestore(d)).toList());
  }

    Future<void> addExpense({
    required String description,
    required double amount,
    required DateTime date,
  }) async {
    final monthKey = "${date.year}-${date.month.toString().padLeft(2, '0')}";
    final monthDocRef = expenseRef.doc(monthKey);
    final entryRef = monthDocRef.collection('entries').doc();

    await database.runTransaction((tx) async {
      final monthSnap = await tx.get(monthDocRef);
      double currentTotal = 0;
      if (monthSnap.exists) {
        final data = monthSnap.data()!;
        if (data.containsKey('total')) {
          final value = data['total'];
          currentTotal =
              (value is int) ? value.toDouble() : (value as double);
        }
      } else {
        tx.set(monthDocRef, {'total': 0});
      }

      tx.set(entryRef, {
        'description': description,
        'amount': amount,
        'date': Timestamp.fromDate(date),
      });

      tx.update(monthDocRef, {'total': currentTotal + amount});
    });
  }


  Stream<List<Map<String, dynamic>>> streamMonthlyExpenses() {
    return expenseRef.snapshots().asyncMap((snap) async {
      List<Map<String, dynamic>> monthlyTotals = [];

      for (var doc in snap.docs) {
        double total = 0;

        // Get all daily expenses under this month
        final daysSnap = await expenseRef.doc(doc.id).collection('entries').get();

        for (var dayDoc in daysSnap.docs) {
          final data = dayDoc.data();
          total += (data['amount'] ?? 0).toDouble();
        }

        monthlyTotals.add({
          'month': doc.id,
          'total': total,
        });
      }

      monthlyTotals.sort((a, b) => b['month'].compareTo(a['month']));
      return monthlyTotals;
    });
  }
}