import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(MasterBagasiApp());
}

class MasterBagasiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Masterbagasi Test',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'NunitoSans',
      ),
      home: HomeScreen(),
    );
  }
}
