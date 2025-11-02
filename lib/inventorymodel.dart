import 'package:cloud_firestore/cloud_firestore.dart';

class InventoryItems {
  String name;
  String catagory;
  double purchase;
  double sell;
  double stock;
  String unit;

  InventoryItems({
    required this.name,
    required this.catagory,
    required this.purchase,
    required this.sell,
    required this.stock,
    required this.unit,
  });

  factory InventoryItems.fromfirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return InventoryItems(
      name: data["name"],
      catagory: data["catagory"],
      purchase:
          (data["purchase"] is int)
              ? (data["purchase"] as int).toDouble()
              : (data["purchase"] ?? 0.0),
      sell:
          (data["sell"] is int)
              ? (data["sell"] as int).toDouble()
              : (data["sell"] ?? 0.0),
      stock:
          (data["stock"] is int)
              ? (data["stock"] as int).toDouble()
              : (data["stock"] ?? 0.0),
      unit: data["unit"],
    );
  }
}
