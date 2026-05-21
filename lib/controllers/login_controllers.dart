import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  var isObscure = true.obs;

  void togglePasswordVisibility() {
    isObscure.value = !isObscure.value;
  }

  Future<void> login(String username, String password) async {
    // hardcoded login
    if(username.length < 5){
      Get.snackbar('Error', 'Username minimal 5 karakter', backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }
    if(password == '109' ){
      SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('isLogged', true);
          await prefs.setString('username', username.trim());
          
          Get.snackbar('Success', 'Login Berhasil', backgroundColor: Colors.green, colorText: Colors.white);
          Get.offAllNamed('/books');
        } else {
        Get.snackbar('Error', 'Password nya 109 bang', backgroundColor: Colors.red, colorText: Colors.white);
      }
    }
    // if (username == 'fare' && password == '109') {
    //   SharedPreferences prefs = await SharedPreferences.getInstance();
    //   await prefs.setBool('isLogged', true);
      
    //   Get.snackbar('Success', 'Login Berhasil', backgroundColor: Colors.green, colorText: Colors.white);
    //   Get.offAllNamed('/books');
    // } else {
    //   Get.snackbar('Error', 'Username atau Password salah', backgroundColor: Colors.red, colorText: Colors.white);
    // }
  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLogged');
    await prefs.remove('username');
    Get.offAllNamed('/login');
    Get.snackbar('Logout', 'Anda berhasil logout', backgroundColor: Colors.red, colorText: Colors.white);
  }
}



