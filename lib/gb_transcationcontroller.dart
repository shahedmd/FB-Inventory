// controllers/gb_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GbController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final Rxn<GbMember> selectedMember = Rxn<GbMember>();
  final isLoading = false.obs;

  CollectionReference get membersRef => _db.collection('Govering_Body');   
  CollectionReference get txnsRef => _db.collection('GB_Transaction');

  // Stream of members (real-time)
  Stream<List<GbMember>> streamMembers() {
    return membersRef.orderBy('name').snapshots().map((snap) =>
        snap.docs.map((d) => GbMember.fromDoc(d)).toList());
  }
 
  // Stream of transactions for a gb member
  Stream<List<GbTransaction>> streamTransactions(String gbId) {
    return txnsRef
        .where('gb_id', isEqualTo: gbId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => GbTransaction.fromDoc(d)).toList());
  }

  // Add a new member
  Future<void> addMember({
    required String name,
    required String designation,
    required String phone,
    required String email,
    required String address,
  }) async {
    try {
      isLoading.value = true;
      final docRef = membersRef.doc(); // auto id
      final member = {
        'name': name,
        'designation': designation,
        'phone': phone,
        'email': email,
        'address': address,
        'join_date': FieldValue.serverTimestamp(),
        'totalbalance': 0.0,
      };
      await docRef.set(member);
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  // Update member
  Future<void> updateMember(String id, Map<String, dynamic> updates) async {
    await membersRef.doc(id).update(updates);
  }

  // Delete member (optionally delete transactions too)
  Future<void> deleteMember(String id, {bool deleteTransactions = false}) async {
    final batch = _db.batch();
    batch.delete(membersRef.doc(id));
    if (deleteTransactions) {
      final txns = await txnsRef.where('gb_id', isEqualTo: id).get();
      for (var t in txns.docs) {
        batch.delete(t.reference);
      }
    }
    await batch.commit();
  }

  // Add transaction and update GB total_balance atomically
  Future<void> addTransaction({
    required String gbId,
    required String type, // 'credit' or 'debit'
    required double amount,
    String description = '',
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw Exception('Not authenticated');

    final newTxnRef = txnsRef.doc();

    await _db.runTransaction((transaction) async {
      // read current member doc
      final memberRef = membersRef.doc(gbId);
      final memberSnap = await transaction.get(memberRef);
      if (!memberSnap.exists) throw Exception('GB member not found');

      final currentBalance = (memberSnap.get('totalbalance') ?? 0).toDouble();

      // calculate new balance
      double newBalance = currentBalance;
      // credit: company pays GB -> increase GB balance (company owes GB)
      if (type == 'credit') {
        newBalance = currentBalance + amount;
      // ignore: curly_braces_in_flow_control_structures
      } else if (type == 'debit') newBalance = currentBalance - amount;
      // ignore: curly_braces_in_flow_control_structures
      else throw Exception('Invalid transaction type');

      // set transaction doc
      transaction.set(newTxnRef, {
        'gb_id': gbId,
        'date': FieldValue.serverTimestamp(),
        'type': type,
        'amount': amount,
        'description': description,
        'created_by': user.uid,
      });

      // update total_balance atomically
      transaction.update(memberRef, {'totalbalance': newBalance});
    });
  }

  // Summary convenience: total payables (company owes) & receivables (company to receive)
  Future<Map<String, double>> fetchSummary() async {
    final snapshot = await membersRef.get();
    double totalCompanyOwes = 0.0;
    double totalCompanyReceives = 0.0;
    for (var doc in snapshot.docs) {
      final b = (doc.get('totalbalance') ?? 0).toDouble();
      if (b > 0) totalCompanyOwes += b; // company owes GB
      if (b < 0) totalCompanyReceives += b.abs(); // GB owes company
    }
    return {
      'companyOwes': totalCompanyOwes,
      'companyReceives': totalCompanyReceives,
    };
  }
}
