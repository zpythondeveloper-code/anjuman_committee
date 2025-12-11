import 'package:anjuman_committee/views/other/hook/my_hook.dart';
import 'package:get/get.dart';
import 'package:app_links/app_links.dart';

import '../../res/routes/routes_name.dart';

class AppLinkService {
  static final AppLinks appLinks = AppLinks();

  static Future<void> initialize() async {
    // Background link (cold start)
    final initialUri = await appLinks.getLatestLink();
    if (initialUri != null) {
      handleLink(initialUri.toString());
    }

    // Foreground / warm link stream
    appLinks.uriLinkStream.listen((uri) {
      handleLink(uri.toString());
    });
  }

  static void handleLink(String link) {
    if (link.isEmpty) return;

    final uri = Uri.parse(link);
    final segments = uri.pathSegments;

    print("Incoming App Link => $uri");

    // -----------------------------------------
    // CASE 1: myapp://users
    // -----------------------------------------
    if (uri.host == "users" || segments.contains("users")) {
      print("Route: User List");
      Get.toNamed(RoutesName.hookScreen);
      return;
    }

    // -----------------------------------------
    // CASE 2: myapp://user?id=5
    // -----------------------------------------
    if (uri.host == "user" || segments.contains("user")) {
      final id = uri.queryParameters['id'] ?? "0";
      print("Route: User Detail | id=$id");

      Get.toNamed(RoutesName.userDetailScreen, arguments: {"id": id});
      return;
    }

    // -----------------------------------------
    // Fallback for unknown URLs
    // -----------------------------------------
    print("Unknown app link received: $uri");
  }
}
