import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/Campaign/viewCampaign.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Blood/blood2.dart';
import 'package:http/http.dart';

import 'bloodreg.dart';


class BloodPage extends StatefulWidget {
  const BloodPage({Key? key}) : super(key: key);

  @override
  State<BloodPage> createState() => _BloodPageState();
}
Future<dynamic> getData() async {
  var response= await get(Uri.parse('${Con.url}/donationList.php'));
  print(response.body);

  return jsonDecode(response.body);
}
class _BloodPageState extends State<BloodPage> {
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
                ],
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      width: 430,
                      height: 137,
                      decoration: const BoxDecoration(
                          color: Color(0xffC8C8D3),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(top: 25,),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back_rounded, size: 40,),
                                onPressed: () {
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(builder: (context) => UserHomePage()),
                                  // );
                                },
                              ),
                              SizedBox(width: 290,),
                              IconButton(
                                icon: Icon(Icons.add, size: 40,),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => BloodRegistrationPage()),
                                  );
                                },
                              ),

                            ],
                          ),
                          SizedBox(height: 15,),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Blood Donation',
                              style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                          Container(
                            width: 205,
                            height: 60,
                            decoration: BoxDecoration(
                              color: Color(0xff5A5570)
                            ),
                            padding: EdgeInsets.only(left: 44, top: 10),
                            child: Text('Donors',
                            style: TextStyle(color: Color(0xffFFFFFF), fontSize: 32, fontWeight: FontWeight.bold),),
                          ),
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewCampaignByUser()));
                        },
                        child: Container(
                          width: 205,
                          height: 60,
                          decoration: BoxDecoration(
                              color: Color(0xffFFFFFF)
                          ),
                          padding: EdgeInsets.only(left: 31, top: 10),
                          child: Text('Campaign',
                            style: TextStyle(color: Color(0xff000000), fontSize: 32, fontWeight: FontWeight.bold),),
                        ),
                      ),
                    ],
                  ),


                  SizedBox(height: 0,),
                  Padding(
                    padding: const EdgeInsets.only (left: 8.0),
                  ),
                  SingleChildScrollView(
                    child: Container(
                      height:700 ,
                      child: FutureBuilder(
                      future: getData(),
                      builder: (context,snapshot){
                      if(snapshot.hasData) {
                         return ListView.builder(
                          itemCount: snapshot.data!.length,
                          itemBuilder: (context,index){
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8.0, left: 15, right: 15),
                              child: Container(
                                width: 500,
                                height: 100,
                                color: Colors.white,
                                // padding: EdgeInsets.only(left:8),
                                child: Row(
                                  children: [
                                    // Container(
                                    //   height: 80,
                                    //   width: 65,
                                    //   color: Colors.black,
                                    //   child: Image(image: AssetImage("assets/images/Blood.jpg"),),
                                    // ),
                                    Expanded(
                                      child: Container(

                                        color: Colors.white,
                                        padding: EdgeInsets.only(left: 50),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(snapshot.data![index]['bgrp'],
                                              style: TextStyle(color: Color(0xff000000), fontSize: 24, fontWeight: FontWeight.bold),),
                                            Text(snapshot.data![index]['uname'],
                                              style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                            Text(snapshot.data![index]['place'],
                                              style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],

                                ),
                              ),
                            );
                          },

                        );
                      }
                      else{
                        return Text('Could not load');
                      };

                      }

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


