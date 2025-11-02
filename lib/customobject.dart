// ignore_for_file: deprecated_member_use
import 'package:fair_bangla_inventory/Mobile_Screen/userprofile.dart';
import 'package:fair_bangla_inventory/firebaseauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'globalvar.dart';

Widget customText(
  String title,
  Color textcolors,
  double fontSize,
  FontWeight fontW,
) {
  return Text(
    title,
    textAlign: TextAlign.center,
    style: TextStyle(
      color: textcolors,
      fontSize: fontSize.sp,
      fontWeight: fontW,
    ),
  );
}

Widget customButton(String title, GestureTapCallback callback) {
  return Container(
    height: 55.h,
    width: 180.w,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(15.r)),
      color: colors,
    ),
    child: Center(
      child: InkWell(
        onTap: callback,
        child: customText(title, white, 25, FontWeight.bold),
      ),
    ),
  );
}

Widget responsiveEmailTextFeild(TextEditingController emailCtrl) {
  return SizedBox(
    child: TextFormField(
      controller: emailCtrl,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: 'Email',
        labelStyle: TextStyle(color: colors),
        prefixIcon: Icon(Icons.email, color: colors),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: colors, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 2),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Email is required';
        }
        final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');
        if (!emailRegex.hasMatch(value.trim())) {
          return 'Enter a valid email address';
        }
        return null;
      },
      style: TextStyle(fontSize: 14.sp),
    ),
  );
}

Widget responsiveTextfeild(TextEditingController contrl, String label) {
  return SizedBox(
    child: TextFormField(
      controller: contrl,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: colors),
        prefixIcon: Icon(Icons.email, color: colors),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: colors, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 2),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return ' $label is required';
        }

        return null;
      },
      style: TextStyle(fontSize: 14.sp),
    ),
  );
}

Widget buildDashboardCard(Map<String, dynamic> item, double width) {
  return InkWell(
    onTap: () => Get.to(item["page"]),
    borderRadius: BorderRadius.circular(20.r),
    child: Container(
      width: width.w,
      height: 150.h,
      decoration: BoxDecoration(
        color: item["color"].withOpacity(0.12),
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: item["color"].withOpacity(0.3),
            blurRadius: 8.r,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28.r,
            backgroundColor: item["color"],
            child: Icon(item["icon"], color: white, size: 28.sp),
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: customText(
              item["title"],
              Colors.black87,
              14,
              FontWeight.w600,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget floatingButton() {
  return FloatingActionButton(
    onPressed: () {},
    backgroundColor: colors,
    shape: CircleBorder(),

    child: Icon(Icons.add, color: white),
  );
}

Widget bottomNavbar() {
  final authCtrl = Get.put(FirebaseAuthController());
  return BottomAppBar(
    color: colors,
    shape: const CircularNotchedRectangle(),
    notchMargin: 10.r,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          icon: Icon(Icons.person, color: white, size: 40.sp),
          onPressed: () {
            Get.to(()=> UserProfile());
          },
        ),
        SizedBox(width: 70.w),
        IconButton(
          icon: Icon(Icons.logout, color: white, size: 40.sp),
          onPressed: () {
            authCtrl.logout();
          },
        ),
      ],
    ),
  );
}

Widget infoItem(
  IconData icon,
  String label,
  String value, {
  bool highlight = false,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: Colors.pink.shade400, size: 20),
      const SizedBox(width: 8),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customText(label, colors, 12, FontWeight.w500),
          customText(value, colors, 14, FontWeight.w500),
        ],
      ),
    ],
  );
}

Widget userInfo(String name, String designation, String email, String phone, double totalbalance) {
  return Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFFFFE6F0), Color(0xFFFFC1E3)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.pink.withOpacity(0.2),
          blurRadius: 10,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.pink.shade200,
              child: const Icon(Icons.person, color: Colors.white, size: 30),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customText(name, Colors.pink.shade900, 18, FontWeight.bold),
                customText(
                  designation,
                  Colors.pink.shade900,
                  14,
                  FontWeight.bold,
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 16),
        const Divider(thickness: 1, color: Color(0xFFFFB6C1)),
        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            infoItem(Icons.phone, 'Phone', phone),
            infoItem(Icons.email, 'Email', email),
          ],
        ),

        const SizedBox(height: 12),
        infoItem(
          Icons.account_balance_wallet,
          'Total Balance',
          totalbalance.toString(),
          highlight: true,
        ),
      ],
    ),
  );
}
