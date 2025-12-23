import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tasks/page/TaskPage.dart';


void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'No-Loss Bets',
      debugShowCheckedModeBanner: false,
        home: TaskPage(),
      theme: ThemeData.dark().copyWith(
        colorScheme: ThemeData.dark().colorScheme.copyWith(
          primary: Colors.deepPurpleAccent,
        ),
      ),
    );
  }
}