import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class UserDetailsController extends GetxController {
  var userId = ''.obs;
  var userData = Rxn<Map<String, dynamic>>();
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;

    // Expecting Map from AppLinkService: {"id": "5"}
    if (args != null && args["id"] != null) {
      userId.value = args["id"].toString(); // Always safe
    }
    fetchUserDetails();
    print("Received ID from App Link: ${userId.value}");
  }

  Future<void> fetchUserDetails() async {
    isLoading.value = true;

    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/users/$userId'),
      );
      if (response.statusCode == 200) {
        userData.value = json.decode(response.body);
        isLoading.value = false;
      }
    } catch (e) {
      print("Error fetching user details: $e");
    }
    isLoading.value = false;
  }
}
