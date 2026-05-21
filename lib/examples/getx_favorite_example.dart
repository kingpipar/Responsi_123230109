// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SimpleSpell {
//   final int index;
//   final String spell;
//   SimpleSpell({required this.index, required this.spell});
// }

// class SimpleSpellController extends GetxController {
//   var spells = <SimpleSpell>[
//     SimpleSpell(index: 1, spell: 'Expelliarmus'),
//     SimpleSpell(index: 2, spell: 'Lumos'),
//     SimpleSpell(index: 3, spell: 'Accio'),
//   ].obs;

//   // reactive set of favorite IDs
//   var favoriteIds = <int>{}.obs;

//   bool isFavorite(SimpleSpell s) => favoriteIds.contains(s.index);

//   void toggleFavorite(SimpleSpell s) {
//     if (favoriteIds.contains(s.index)) {
//       favoriteIds.remove(s.index);
//       Get.snackbar('Removed', '${s.spell} removed', snackPosition: SnackPosition.BOTTOM);
//     } else {
//       favoriteIds.add(s.index);
//       Get.snackbar('Added', '${s.spell} added', snackPosition: SnackPosition.BOTTOM);
//     }
//   }
// }

// class GetXFavoriteExample extends StatelessWidget {
//   final SimpleSpellController controller = Get.put(SimpleSpellController());

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('GetX Favorite Example')),
//       body: Obx(() {
//         return ListView.builder(
//           itemCount: controller.spells.length,
//           itemBuilder: (context, i) {
//             final s = controller.spells[i];
//             return ListTile(
//               title: Text(s.spell),
//               trailing: Obx(() {
//                 final isFav = controller.favoriteIds.contains(s.index);
//                 return IconButton(
//                   icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
//                       color: isFav ? Colors.red : null),
//                   onPressed: () => controller.toggleFavorite(s),
//                 );
//               }),
//             );
//           },
//         );
//       }),
//     );
//   }
// }
