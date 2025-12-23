import 'package:flutter/material.dart';

import '../controller/TaskController.dart';
import 'package:get/get.dart';

class TaskPage extends StatelessWidget {
  final TaskController controller = Get.put(TaskController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tasks"), actions: [
        IconButton(icon: Icon(Icons.refresh), onPressed: controller.fetchTasks)
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showInputDialog(),
        child: Icon(Icons.cloud_upload),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.tasks.length,
          itemBuilder: (context, index) {
            final task = controller.tasks[index];
            return Card(
              child: ListTile(
                title: Text(task['title']),
                subtitle: Text(task['desc']),
              ),
            );
          },
        );
      }),
    );
  }

  void _showInputDialog() {
    final titleC = TextEditingController();
    final descC = TextEditingController();
    Get.defaultDialog(
      title: "Upload Data",
      content: Column(
        children: [
          TextField(controller: titleC, decoration: InputDecoration(hintText: "Title")),
          TextField(controller: descC, decoration: InputDecoration(hintText: "Description")),
        ],
      ),
      onConfirm: () => controller.uploadTask(titleC.text, descC.text),
    );
  }
}