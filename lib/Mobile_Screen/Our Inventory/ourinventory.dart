import 'package:fair_bangla_inventory/Mobile_Screen/Our%20Inventory/additems.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/firestorequery.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:fair_bangla_inventory/inventorymodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OurInventoryPage extends StatefulWidget {
  const OurInventoryPage({super.key});

  @override
  State<OurInventoryPage> createState() => _OurInventoryPageState();
}

class _OurInventoryPageState extends State<OurInventoryPage> {
  final TextEditingController searchCtrl = TextEditingController();

  final ctrl =  Get.put(Firestorequery());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors,
        title:  customText('Our Inventory', white, 24, FontWeight.bold),
        centerTitle: true,
        iconTheme: IconThemeData(color: white),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
Get.dialog(AddItems());
        },
        icon: const Icon(Icons.add),
        label: const Text("Add Product"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: searchCtrl,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search product...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (val) {
              },
            ),
            const SizedBox(height: 10),

            // 📋 Product List
            Expanded(
              child: StreamBuilder<List<InventoryItems>> (stream: ctrl.getInventoryItems(), builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No Items found'));
          }

          final data = snapshot.data;

          return ListView.builder(
                  itemCount: data!.length,
                  itemBuilder: (context, i) {
                    final p = data[i];
                    final totalValue = p.purchase * p.stock;
                    final isLowStock = p.stock < 10;

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 5),
                      child: ListTile(
                        title: Text(
                          p.name,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isLowStock ? Colors.redAccent : Colors.black,
                          ),
                        ),
                        subtitle: Text(
                          "Stock: ${p.stock} ${p.unit} | Purchase: ৳${p.purchase} | Sell: ৳${p.sell}",
                        ),
                        trailing: Text(
                          "৳${totalValue.toStringAsFixed(2)}",
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        onTap: () {
                        },
                      ),
                    );
                  },
                );
          
          
          
          }) 
            ),

           
          ],
        ),
      ),
    );
  }
}


