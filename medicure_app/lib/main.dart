import 'package:flutter/material.dart';
import 'package:medicure_app/screens/DOCTOR/doctorIndexHome.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showOnlineShift.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalfirst/hospitalindex.dart';
import 'package:medicure_app/screens/USER/FirstPages/appindex.dart';
import 'package:medicure_app/screens/auth/login.dart';
import 'package:medicure_app/screens/demo/marking.dart';
import 'package:medicure_app/screens/demo/searchBar.dart';
import 'package:medicure_app/screens/demo/searchBarApi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
