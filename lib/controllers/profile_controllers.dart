import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController{

    Future<void> profil(String username) async {
    // hardcoded profile
    if (username == 'fare') {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLogged', true);
      
      Get.snackbar('Success', 'Login Berhasil', backgroundColor: Colors.green, colorText: Colors.white);
      Get.offAllNamed('/books');
    } else {
      Get.snackbar('Error', 'Username atau Password salah', backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

}