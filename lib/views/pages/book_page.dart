import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/book_controllers.dart';
import '../../controllers/profile_controllers.dart';
import '../../controllers/login_controllers.dart';
import '../widget/book_card.dart';

class BookPage extends GetView<BookController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Books'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // Retrieve ProfileController and call logout
              final profileController = Get.put(ProfileController());
              // profileController.profil(required this.username);
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Retrieve LoginController and call logout
              final loginController = Get.put(LoginController());
              loginController.logout();
            },
          )
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.books.isEmpty) {
          return const Center(child: Text('No books found'));
        }
        return ListView.builder(
          itemCount: controller.books.length,
          itemBuilder: (context, index) {
            final buku = controller.books[index];
            return BookCard(book: buku);
          },
        );
      }),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0,),
        child: SizedBox(
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              elevation: 20,
            ),
            onPressed: () {
              Get.offNamed('/spells');
            },
            child: const Text('Spells', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }
}
