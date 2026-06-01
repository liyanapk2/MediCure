import 'package:flutter/material.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';

class OnlineDonePage extends StatefulWidget {
  const OnlineDonePage({Key? key}) : super(key: key);

  @override
  State<OnlineDonePage> createState() => _OnlineDonePageState();
}

class _OnlineDonePageState extends State<OnlineDonePage> {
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
              // Navigator.push(context, MaterialPageRoute(builder: (context)=>UserHomePage()));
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
