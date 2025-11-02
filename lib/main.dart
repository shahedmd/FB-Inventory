import 'package:fair_bangla_inventory/Mobile_Screen/mobilewelcomepage.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/mobilesubadmindashboard.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/mobilesuperadmindashboard.dart';
import 'package:fair_bangla_inventory/Web_Screen/webhomepage.dart';
import 'package:fair_bangla_inventory/firebase_options.dart';
import 'package:fair_bangla_inventory/globalvar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await GetStorage.init();

  final box = GetStorage();
  final savedUid = box.read('uid');
  final savedRole = box.read('role');

  runApp(MyApp(
    savedUid: savedUid,
    savedRole: savedRole,
  ));
}

class MyApp extends StatefulWidget {
  final String? savedUid;
  final String? savedRole;

  const MyApp({
    super.key,
    this.savedUid,
    this.savedRole,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double heightFinal = 1040.0;
    double widthFinal = 1440.0;

    if (screenWidth > 1600) {
      heightFinal = 1050.0;
      widthFinal = 1680.0;
    }
    if (screenWidth > 1800) {
      heightFinal = 1280.0;
      widthFinal = 1980.0;
    }
    if (650 > screenWidth) {
      heightFinal = 932.0;
      widthFinal = 430.0;
    }

    Widget initialPage;

    if (widget.savedUid != null && widget.savedRole != null) {
      if (widget.savedRole == "Super Admin") {
        initialPage = const Mobilesuperadmindashboard();
      } else if (widget.savedRole == "Sub Admin") {
        initialPage = const Mobilesubadmindashboard();
      } else {
        initialPage = const MobileWelcomePage();
      }
    } else {
      initialPage = const MobileWelcomePage();
    }

    return ScreenUtilInit(
      designSize: Size(widthFinal, heightFinal),
      minTextAdapt: false,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            iconTheme:  IconThemeData(color: white),
          ),
          home: child,
        );
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 650) {
            return initialPage; // Mobile view
          }
          return const WebHomePage(); // Web view
        },
      ),
    );
  }
}
