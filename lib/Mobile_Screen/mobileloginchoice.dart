// ignore_for_file: deprecated_member_use

import 'package:fair_bangla_inventory/Mobile_Screen/mobileloginpage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fair_bangla_inventory/customobject.dart';
import 'package:get/get.dart';
import 'package:fair_bangla_inventory/globalvar.dart';


class MobileLoginChoice extends StatelessWidget {
  const MobileLoginChoice({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Column(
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
                ],
              ),
            ),
 

            SizedBox(height: 50.h,),

            customText("Select Your Designated Login Panel & Enter The Creadentials To Access", greyblack, 16, FontWeight.bold),

            SizedBox(height: 35.h,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              InkWell(
                onTap: ()=> Get.to(Mobileloginpage(choice: "Super Admin",)),
                child: Container(
                  height: 130.h, width: 150.w,
                  padding: EdgeInsets.all(15.r),
                  decoration: BoxDecoration(color: Colors.pinkAccent, borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Column(children: [
                    Icon(Icons.admin_panel_settings, size: 50.sp,),
                    SizedBox(height:  10.h,),
                    customText("Super_Admin", Colors.white, 18, FontWeight.w500)
                  ],),
                ),
              ),

              SizedBox(width: 50.w,), 

              InkWell(
                                onTap: ()=> Get.to(Mobileloginpage(choice: "Sub Admin",)),

                child: Container(
                  height: 130.h, width: 150.w,
                  padding: EdgeInsets.all(15.r),
                  decoration: BoxDecoration(color: Colors.lightBlue, borderRadius: BorderRadius.all(Radius.circular(15))),
                  child: Column(children: [
                    Icon(Icons.people, size: 50.sp,),
                    SizedBox(height:  10.h,),
                    customText("Sub_Admin", Colors.white, 18, FontWeight.w500)
                  ],),
                ),
              )
            ],)
          ],
        ),
      ),
    );
  }
}
