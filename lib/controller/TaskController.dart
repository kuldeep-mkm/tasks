import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TaskController extends GetxController {
  var tasks = [].obs;
  var isLoading = true.obs;

  // Use http://10.0.2.2/ for Android Emulator
  // Use http://localhost/ for iOS Simulator
  final String url = Platform.isAndroid
      ? "http://192.168.31.88/task_api/index.php" // Special alias for Android
      : "http://localhost:8888/task_api/index.php";

  @override
  void onInit() {
    fetchTasks();
    super.onInit();
  }

  Future<void> fetchTasks() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        tasks.value = json.decode(response.body);
      }
    } catch (e) {
      Get.snackbar("Connection Error", "Is your PHP server running? ${e..toString()}");
    } finally {
      isLoading(false);
    }
  }

  Future<void> uploadTask(String title, String desc) async {
    try {
      isLoading(true);
      final response = await http.post(
        Uri.parse(url),
        body: jsonEncode({"title": title, "desc": desc}),
      );
      if (response.statusCode == 200) {
        fetchTasks(); // Reload the list
          // Close the dialog
      }
    } catch (e) {
      Get.snackbar("Upload Error", e.toString());
    }finally {
      isLoading(false);
      Get.back();
    }
  }
}