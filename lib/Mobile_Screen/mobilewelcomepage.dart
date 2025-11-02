// ignore_for_file: deprecated_member, deprecated_member_use
import 'package:fair_bangla_inventory/Mobile_Screen/mobileloginchoice.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fair_bangla_inventory/globalvar.dart';

class MobileWelcomePage extends StatelessWidget {
  const MobileWelcomePage({super.key});

  @override
  Widget build(BuildContext context) { 
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 280.h,
            width: width,
            child: Stack(
              children: [
                Positioned(
                  right: -60.w,
                  bottom: 140.h,
                  child: Container(
                    height: 180.h,
                    width: 180.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors,
                    ),
                  ),
                ),

                Positioned(
                  right: -90.w,
                  top: 100.h,
                  child: Container(
                    height: 150.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 15,
                          spreadRadius: 2,
                          offset: Offset(5, 5),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  left: -60.w,
                  bottom: 100.h,
                  child: Container(
                    height: 280.h,
                    width: 280.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 8,
                          spreadRadius: 1,
                          offset: Offset(5, 5),
                        ),
                      ],
                    ),
                  ),
                ),

                // Your page content
              ],
            ),
          ),

          customText(
            "Fair Bangla Inventory System",
            colors,
            24,
            FontWeight.bold,
          ),
          SizedBox(height: 15.h),
          SizedBox(
            width: 400.w,
            child: customText(
              "Manage our Business's and Personal Finance With Fair Bangla Inventory. Store, Share & Calculate your invoice's and Sales/Expenses",
              Colors.black,
              15,
              FontWeight.w500,
            ),
          ),

          SizedBox(height: 40.h),

          customButton("Log In", () => Get.to(() => MobileLoginChoice())),

          SizedBox(height: 25.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              customText(
                "Don't Have An Account?? ",
                greyblack,
                16,
                FontWeight.w300,
              ),
              SizedBox(width: 5.w),
              customText(" Click To Contact Us!", colors, 16, FontWeight.w600),
            ],
          ),
        ],
      ),
    );
  }
}
