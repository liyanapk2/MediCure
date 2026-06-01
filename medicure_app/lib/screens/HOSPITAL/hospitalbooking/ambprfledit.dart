import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambprfl.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambulance.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctor1.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfl.dart';
import 'package:http/http.dart';


class AmbulanceProfileEditPage extends StatefulWidget {
   AmbulanceProfileEditPage({

     Key? key,required this.name,required this.age,required this.place,required this.phone,required this.veh_no


  }) : super(key: key);
   var name;
   var age;
   var place;
   var phone;
   var veh_no;

  @override
  State<AmbulanceProfileEditPage> createState() => _AmbulanceProfileEditPageState();
}

class _AmbulanceProfileEditPageState extends State<AmbulanceProfileEditPage> {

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
                    Color(0xffb08787),
                    Color(0xff65403f),
                    Color(0xff3f1a19),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        width: 500,
                        height: 137,
                        decoration: const BoxDecoration(
                            color: Color(0xff735353),
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(70))),
                        padding: EdgeInsets.only(top: 25),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: Icon(Icons.arrow_back_rounded, size: 40,color: Colors.white,),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(builder: (context) => AmbulancePage()),
                                    // );
                                  },
                                ),

                              ],
                            ),
                            SizedBox(height: 15,),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                'Ambulance Profile',
                                style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                            )
                          ],
                        )
                    ),
                    SizedBox(height: 10,),

                    Padding(
                      padding: const EdgeInsets.only(left: 30, top: 80),
                      child: Container(
                        width: 350,
                        height: 350,
                        color: Color(0xffEEE9F2),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15, top: 5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [

                                  SizedBox(width: 50,),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 10, left: 230),
                                    child:IconButton(
                                      icon: Icon(Icons.edit, size: 30),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(builder: (context) => ambulanceprofile()),
                                        );
                                      },
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: 10,),
                              Text('Name            :   ${widget.name}',
                                style: TextStyle(color: Colors.black, fontSize: 25,),),
                              SizedBox(height: 10,),
                              Text('Age                :  ${widget.age}',
                                style: TextStyle(color: Colors.black, fontSize: 25,),),
                              SizedBox(height: 10,),
                              Text('Place Name :  ${widget.place}',
                                style: TextStyle(color: Colors.black, fontSize: 25,),),
                              SizedBox(height: 10,),
                              Text('Phone no      :  ${widget.phone}',
                                style: TextStyle(color: Colors.black, fontSize: 25,),),
                              SizedBox(height: 10,),
                              Text('Vehicle no    :  ${widget.veh_no}',
                                style: TextStyle(color: Colors.black, fontSize: 25,),),
                              SizedBox(height: 10,),


                            ],
                          ),
                        ),
                      ),
                    ),






                  ],
                ),
              )
          )
      ),
    );
  }
}


