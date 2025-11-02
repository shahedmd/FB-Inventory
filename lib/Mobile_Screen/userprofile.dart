import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/firestorequery.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../globalvar.dart';



class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  final firestoreController = Get.put(Firestorequery()) ;
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: floatingButton(),
        bottomNavigationBar: bottomNavbar(),

        appBar: AppBar(
          iconTheme: IconThemeData(color: white),
          backgroundColor: colors,
          centerTitle: true,
          title: customText(
            "Fair Bangla Inventory",
            white,
            25,
            FontWeight.bold,
          ),
        ),

        body: SizedBox(width: double.infinity, child: Column(children: [
          FutureBuilder(future: firestoreController.getUser(), builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    if (snapshot.hasError) {
      return Center(child: Text('Error: ${snapshot.error}'));
    }

    if (!snapshot.hasData || snapshot.data == null) {
      return const Center(child: Text('No user data found'));
    }

    final data = snapshot.data!;
           
            return userInfo( data.name, data.designation, data.email, data.phone, data.totalbalance);
          },)
        ],),),
    ));
  }
}

