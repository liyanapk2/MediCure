import 'package:flutter/material.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/onlinepatientdetail.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';

import 'hospitalbooking.dart';


class HospitalOnlinePage extends StatefulWidget {
  const HospitalOnlinePage({Key? key}) : super(key: key);

  @override
  State<HospitalOnlinePage> createState() => _HospitalOnlinePageState();
}

class _HospitalOnlinePageState extends State<HospitalOnlinePage> {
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
                          IconButton(
                            icon: Icon(Icons.arrow_back_rounded, size: 40,color: Colors.white,),
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                              // );
                            },
                          ),
                          SizedBox(height: 30,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              'Booking',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalbookingPage()));
                        },
                        child: Container(
                          width: 205,
                          height: 60,
                          decoration: BoxDecoration(
                              color: Color(0xffFFFFFF)
                          ),
                          padding: EdgeInsets.only(left: 44, top: 10),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8, top: 7),
                            child: Text('Booking',
                              style: TextStyle(color: Color(0xff000000), fontSize: 24, fontWeight: FontWeight.bold),),
                          ),
                        ),
                      ),
                      Container(
                        width: 205,
                        height: 60,
                        decoration: BoxDecoration(
                            color: Color(0xff5A5570)
                        ),
                        padding: EdgeInsets.only(left: 31, top: 10),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10,),
                          child: Text('Online consultation',
                            style: TextStyle(color: Color(0xffFFFFFF), fontSize: 22, fontWeight: FontWeight.bold),),
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 10,),
                    child: Text('New Request',
                      style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                  ),


                  // SizedBox(height: 0,),

                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      height:100 ,
                      child: ListView.builder(
                        itemCount: 1,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: InkWell(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>OnlinePatientPage()));
                              },
                              child: Container(
                                width: 390,
                                height: 80,
                                color: Colors.white,
                                // padding: EdgeInsets.only(left:8),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Padding(
                                      padding: EdgeInsets.only(top: 8.0,left: 8),
                                      child: Text('Fathima',
                                        style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                    ),
                                    SizedBox(height: 5,),
                                    Padding(
                                      padding: EdgeInsets.only(top: 2.0,left: 8),
                                      child: Text('Department',
                                        style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                    ),

                                  ],
                                ),
                              ),
                            ),
                          );
                        },

                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 10, top: 10,),
                    child: Text('Confirmed Slots',
                      style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      height:700 ,
                      child: ListView.builder(
                        itemCount: 6,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: InkWell(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>OnlinePatientPage()));
                              },
                              child: Container(
                                width: 390,
                                height: 80,
                                color: Colors.white,
                                // padding: EdgeInsets.only(left:8),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Padding(
                                      padding: EdgeInsets.only(top: 8.0,left: 8),
                                      child: Text('Fathima',
                                        style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                    ),
                                    SizedBox(height: 5,),
                                    Padding(
                                      padding: EdgeInsets.only(top: 2.0,left: 8),
                                      child: Text('Department',
                                        style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                    ),

                                  ],
                                ),
                              ),
                            ),
                          );
                        },

                      ),
                    ),
                  ),






                ],
              ),
            )
        )
    );
  }
}


