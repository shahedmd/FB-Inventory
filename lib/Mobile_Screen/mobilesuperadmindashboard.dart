// ignore_for_file: deprecated_member_use

import 'package:fair_bangla_inventory/customobject.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fair_bangla_inventory/globalvar.dart';

class Mobilesuperadmindashboard extends StatefulWidget {
  const Mobilesuperadmindashboard({super.key});

  @override
  State<Mobilesuperadmindashboard> createState() => _MobileHomePageState();
}

class _MobileHomePageState extends State<Mobilesuperadmindashboard> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    double itemWidth = screenWidth < 600 ? screenWidth / 2.3 : screenWidth / 5;
    return SafeArea(
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: floatingButton(),
        bottomNavigationBar: bottomNavbar(),

        backgroundColor: scaffoldbgColour,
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
        body: SingleChildScrollView(
          child: SizedBox(
            width: screenWidth,
            child: Column(
              children: [
                SizedBox(height: 25.h),
                SizedBox(height: 15.h),

                Wrap(
                  spacing: 30.w,
                  runSpacing: 30.h,
                  children:
                      homepageItems.map((items) {
                        return buildDashboardCard(items, itemWidth);
                      }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
