// import 'package:shared_preferences/shared_preferences.dart';

// class LoginExample {
//   static Future<void> login(String username, String password) async {
//     if (username == 'fare' && password == '109') {
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       await prefs.setBool('isLogged', true);
//       print('login success');
//     } else {
//       print('login failed');
//     }
//   }

//   static Future<void> logout() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.remove('isLogged');
//     print('logged out');
//   }
// }

// // Usage:
// // await LoginExample.login('fare','109');
// // await LoginExample.logout();
