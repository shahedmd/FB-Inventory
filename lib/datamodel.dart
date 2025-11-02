import 'package:cloud_firestore/cloud_firestore.dart';

class UserData {
  String name;
  String designation;
  String phone;
  String email;
  String address;
  double totalbalance;
  String uid;

  UserData({
    required this.name,
    required this.designation,
    required this.phone,
    required this.email,
    required this.address,
    required this.totalbalance,
    required this.uid,
  });

  factory UserData.fromFirestore(Map<String, dynamic> doc) {
    return UserData(
      name: doc["name"],
      designation: doc["designation"],
      phone: doc["phone"],
      email: doc["email"],
      address: doc["address"],
      totalbalance: (doc['totalbalance'] ?? 0).toDouble(),
      uid: doc["uid"],
    );
  }
}

class GbMember {
  final String id;
  final String name;
  final String designation;
  final String phone;
  final String email;
  final String address;
  final double totalBalance;

  GbMember({
    required this.id,
    required this.name,
    required this.designation,
    required this.phone,
    required this.email,
    required this.address,
    required this.totalBalance,
  });

  factory GbMember.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GbMember(
      id: doc.id,
      name: data['name'] ?? '',
      designation: data['designation'] ?? '',
      phone: data['phone'] ?? '',
      email: data['email'] ?? '',
      address: data['address'] ?? '',
      totalBalance: (data['totalbalance'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'designation': designation,
      'phone': phone,
      'email': email,
      'address': address,
      'totalbalance': totalBalance,
    };
  }
}

class GbTransaction {
  final String id;
  final String gbId;
  final Timestamp date;
  final String type;
  final double amount;
  final String description;
  final String createdBy;

  GbTransaction({
    required this.id,
    required this.gbId,
    required this.date,
    required this.type,
    required this.amount,
    required this.description,
    required this.createdBy,
  });

  factory GbTransaction.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GbTransaction(
      id: doc.id,
      gbId: data['gb_id'] ?? '',
      date: data['date'] ?? Timestamp.now(),
      type: data['type'] ?? 'credit',
      amount: (data['amount'] ?? 0).toDouble(),
      description: data['description'] ?? '',
      createdBy: data['created_by'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'gb_id': gbId,
      'date': date,
      'type': type,
      'amount': amount,
      'description': description,
      'created_by': createdBy,
    };
  }
}

class Employee {
  String id;
  String name;
  String designation;
  String address;
  DateTime joinDate;
  double salary;

  Employee({
    required this.id,
    required this.name,
    required this.address,
    required this.designation,
    required this.joinDate,
    required this.salary,
  });

  factory Employee.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return Employee(
      id: data["id"],
      name: data["name"] ?? '',
      address: data["address"] ?? '',
      designation: data["designation"] ?? '',
      joinDate: (data["joiningdate"] is Timestamp)
          ? (data["joiningdate"] as Timestamp).toDate()
          : (data["joiningdate"] ?? DateTime.now()),
      salary: (data["salary"] is int)
          ? (data["salary"] as int).toDouble()
          : (data["salary"] ?? 0.0), 
    );
  }
}

class Salary {
  final String month;
  final double basic;
  final double tda;
  final double bonus;
  final double total;

  Salary({
    required this.month,
    required this.basic,
    required this.tda,
    required this.bonus,
    required this.total,
  });

  factory Salary.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

     double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is int) return value.toDouble();
      if (value is double) return value;
      return 0.0; 
    }

    return Salary(
      month: data['month'] ?? '',
      basic: parseDouble(data['basic']),
      tda: parseDouble(data['tda']),
      bonus: parseDouble(data['bonus']),
      total: parseDouble(data['total']),
    );
  }
}
