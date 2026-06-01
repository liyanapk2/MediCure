import 'package:flutter/material.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';

import 'confirmation.dart';
class DonePage extends StatefulWidget {
  const DonePage({Key? key}) : super(key: key);

  @override
  State<DonePage> createState() => _DonePageState();
}

class _DonePageState extends State<DonePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Colors.white,
                  Color(0xff8cabde),
                  Color(0xff113f8a),
                  Color(0xff031b41),
                ]
            )
        ),
        child: Center(
          child: InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>EmHospitalPage()));
            },
            child: Text(
              "Done",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 60,fontWeight: FontWeight.bold),

            ),
          ),
        ),
      ),
    );
  }
}
