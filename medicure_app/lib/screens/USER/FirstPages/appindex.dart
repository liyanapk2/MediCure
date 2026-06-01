import 'package:flutter/material.dart';
import 'package:medicure_app/screens/USER/FirstPages/selection.dart';

import '../../auth/login.dart';


class AppIndex extends StatefulWidget {
  const AppIndex({Key? key}) : super(key: key);

  @override
  State<AppIndex> createState() => _AppIndexState();
}

class _AppIndexState extends State<AppIndex> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
                ],
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    'M',
                    style: TextStyle(color: Color(0xff5E2626), fontSize: 200),

                  ),
                  SizedBox(height: 10,),
                  Text(
                    'MediCure',
                    style: TextStyle(color: Color(0xffFFFFFF), fontSize: 70),
                  ),
                  SizedBox(
                    height: 35,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 500,
                    decoration: BoxDecoration(
                        color: Color(0xff9594AE),
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(180),
                            topRight: Radius.circular(180))),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [

                        // ElevatedButton(onPressed: (){}, child: Text('Submit')),
                        Padding(
                          padding: const EdgeInsets.only(top: 150),
                          child: InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                            },
                            child: Container(
                                width: 200,
                                height: 50,
                                decoration: BoxDecoration(
                                  //  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white ,
                                ),
                                child:Center(child: Text('Login',style: TextStyle(color: Color(0xff113f8a),fontSize: 20,fontWeight: FontWeight.bold),))

                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>UserorHospitalPage()));
                          },
                          child: Container(
                              width: 200,
                              height: 50,
                              decoration: BoxDecoration(
                                //  borderRadius: BorderRadius.circular(20),
                                color:  Color(0xff113f8a),
                              ),
                              child:Center(child: Text('Register',style: TextStyle(color: Colors.white,fontSize: 20),))

                          ),
                        ),

                      ],
                    ),
                  )
                ],
              ),
            ),
          )),
    );
  }
}
