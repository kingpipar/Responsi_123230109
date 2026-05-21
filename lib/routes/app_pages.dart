import 'package:get/get.dart';
import '../bindings/login_binding.dart';
import '../bindings/book_binding.dart';
import '../bindings/spell_binding.dart';
import '../bindings/fav_binding.dart';
import '../views/pages/login_page.dart';
import '../views/pages/book_page.dart';
import '../views/pages/book_detail.dart';
import '../views/pages/spell_page.dart';
import '../views/pages/fav_page.dart';
import '../views/pages/profile_page.dart';

class AppPages {
  static const INITIAL = '/login';

  static final routes = [
    GetPage(
      name: '/login',
      page: () => LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: '/books',
      page: () => BookPage(),
      binding: BookBinding(),
    ),
    GetPage(
      name: '/book_detail',
      page: () => BookDetail(),
    ),
    GetPage(
      name: '/spells',
      page: () => SpellPage(),
      binding: SpellBinding(),
    ),
    GetPage(
      name: '/favorites',
      page: () => FavPage(),
      binding: FavBinding(),
    ),
    GetPage(
      name: '/profile',
      page: () => const ProfilePage(),
      binding: LoginBinding(),
    ),
  ];
}
