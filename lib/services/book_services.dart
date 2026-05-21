import 'package:http/http.dart' as http;
import '../models/book.dart';

class BookServices {
  static const String _baseUrl = 'https://potterapi-fedeperin.vercel.app/en';

  static Future<List<Book>> fetchBooks() async {
    final response = await http.get(Uri.parse('$_baseUrl/books'));
    if (response.statusCode == 200) {
      return bookFromJson(response.body);
    } else {
      throw Exception('Failed to load books');
    }
  }
}
