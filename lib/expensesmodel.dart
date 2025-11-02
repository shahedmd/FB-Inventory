import 'package:cloud_firestore/cloud_firestore.dart';

class Expensesmodel {
  String id;
  double amount;
  String description;
  DateTime datetime;

  Expensesmodel({
    required this.id,
    required this.amount,
    required this.description,
    required this.datetime,
  });

  factory Expensesmodel.fromFirestore(DocumentSnapshot doc){

    final data = doc.data() as  Map<String, dynamic>;

    return Expensesmodel(id: doc.id, amount: (data['amount'] is int)
          ? (data['amount'] as int).toDouble()
          : (data['amount'] ?? 0.0), description: doc["description"] ?? "", datetime: (data['date'] as Timestamp).toDate());

  }


    Map<String, dynamic> toFirestore() => {
        'description': description,
        'amount': amount,
        'date': Timestamp.fromDate(datetime),
      };
}
