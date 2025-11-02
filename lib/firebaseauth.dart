import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/mobilesubadmindashboard.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/mobilesuperadmindashboard.dart';
import 'package:fair_bangla_inventory/Mobile_Screen/mobilewelcomepage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class FirebaseAuthController extends GetxController {
  final isLoading = false.obs;
  final box = GetStorage(); 

  Future<void> login(String email, String password, String selectedRole) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please enter both email and password");
      return;
    }

    try {
      isLoading.value = true;

      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      String uid = userCredential.user!.uid;

      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('admin_user')
          .doc(uid)
          .get();

      if (!userDoc.exists) {
        await FirebaseAuth.instance.signOut();
        Get.snackbar("Error", "User data not found in Firestore");
        return;
      }

      String role = userDoc['role'];

      if (role != selectedRole) {
        await FirebaseAuth.instance.signOut();
        Get.snackbar(
          "Access Denied",
          "You tried to log in as $selectedRole, but your account is registered as $role.",
        );
        return;
      }


      box.write('uid', uid);
      box.write('role', role);

      if (role == "Super Admin") {
        Get.offAll(() => Mobilesuperadmindashboard());
      } else if (role == "Sub Admin") {
        Get.offAll(() => Mobilesubadmindashboard());
      } else {
        Get.snackbar("Error", "Invalid role assigned");
      }
    } on FirebaseAuthException catch (e) {
      String message = "Login failed";
      if (e.code == 'user-not-found') message = "No user found with this email";
      if (e.code == 'wrong-password') message = "Incorrect password";
      Get.snackbar("Error", message);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    await box.erase(); 

    Get.snackbar("Logout", "You have logged out successfully");
    Get.offAll(() => MobileWelcomePage());
  }
}
