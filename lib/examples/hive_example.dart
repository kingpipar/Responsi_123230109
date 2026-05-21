// import 'package:hive_flutter/hive_flutter.dart';
// // NOTE: Replace `Spell` with your model and ensure adapter is generated with build_runner

// class HiveExample {
//   static Future<void> initAndUse() async {
//     await Hive.initFlutter();
//     // Hive.registerAdapter(SpellAdapter()); // generated adapter
//     var box = await Hive.openBox('demoBox');

//     await box.put('key', 'value');
//     final v = box.get('key');
//     print('value from hive: $v');

//     await box.close();
//   }
// }

// // Usage:
// // await HiveExample.initAndUse();
