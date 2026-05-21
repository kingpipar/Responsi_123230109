import 'package:get/get.dart';
import '../models/book.dart';
import '../services/book_services.dart';

class BookController extends GetxController {
  var books = <Book>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  void fetchBooks() async {
    try {
      isLoading(true);
      var buku = await BookServices.fetchBooks();
      if (buku.isNotEmpty) {
        books.value = buku;
      }
    } finally {
      isLoading(false);
    }
  }
}