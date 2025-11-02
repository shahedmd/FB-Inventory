import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fair_bangla_inventory/datamodel.dart';
import 'package:fair_bangla_inventory/inventorymodel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class Firestorequery extends GetxController {
  Future getUser() async {
    final currentUser = FirebaseAuth.instance.currentUser;

    DocumentSnapshot doc =
        await FirebaseFirestore.instance
            .collection('Govering_Body')
            .doc(currentUser!.uid)
            .get();

    if (doc.exists) {
      return UserData.fromFirestore(doc.data() as Map<String, dynamic>);
    }
    return null;
  }

  Stream<List<InventoryItems>> getInventoryItems() {
    final database = FirebaseFirestore.instance.collection("Our Inventory");

    return database.snapshots().map((snap) {
      return snap.docs.map((e) => InventoryItems.fromfirestore(e)).toList();
    });
  }

  Future <bool>  addItems(
    String catagory,
    String name,
    double purchase,
    double sell,
    double stock,
    String unit,
  ) async {
    final database = FirebaseFirestore.instance.collection("Our Inventory");

    try {
      await database.doc().set({
        "catagory": catagory,
        "name": name,
        "purchase": purchase,
        "sell": sell,
        "stock": stock,
        "unit": unit,
      });

      return true;
    } catch (e) {
      return false;
      
    }
  }
}
