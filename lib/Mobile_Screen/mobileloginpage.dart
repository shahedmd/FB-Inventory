// ignore_for_file: must_be_immutable

import 'package:fair_bangla_inventory/customobject.dart';
import 'package:fair_bangla_inventory/firebaseauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fair_bangla_inventory/globalvar.dart';

class Mobileloginpage extends StatefulWidget {
  String choice;
   Mobileloginpage({super.key,  required this.choice});

  @override
  State<Mobileloginpage> createState() => _MobileloginpageState();
}

class _MobileloginpageState extends State<Mobileloginpage> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  final authCtrl = Get.put(FirebaseAuthController());

  void _submit() {
    if (_formKey.currentState!.validate()) {
      
      authCtrl.login(emailCtrl.text.trim(), passwordCtrl.text.trim(), widget.choice);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 600.h;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 250.h,
                          width: double.infinity,
                          child: Stack(
                            children: [
                              Positioned(
                                top: -230.h,
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: 470.h,
                                  width: 470.w,
                                  decoration: BoxDecoration(
                                    color: colors,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                         customText( "Login", Colors.black, 30, FontWeight.bold),
                        SizedBox(height: 35.h),
                        SizedBox(
                          width: isMobile ? 350.w : 550.w,
                          child: responsiveEmailTextFeild(emailCtrl),
                        ),

                        SizedBox(height: 25.h),

                        SizedBox(
                          width: isMobile ? 350.w : 550.w,
                          child: responsiveTextfeild(passwordCtrl, "Password"),
                        ),

                        SizedBox(height: 25.h),
Obx(() => authCtrl.isLoading.value ? Center(child:  CircularProgressIndicator(),) : 
                        customButton("Log In", () {
                          _submit();
                        }),)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
