import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambulance.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/amulancereg.dart';
import 'package:http/http.dart';


class AmbulanceEditPage extends StatefulWidget {
   AmbulanceEditPage({Key? key,required this.hID}) : super(key: key);
var hID;
  @override
  State<AmbulanceEditPage> createState() => _AmbulanceEditPageState();
}
Future<dynamic> getData() async {
  var response= await get(Uri.parse('${Con.url}/ambList.php'));
  print(response.body);

  return jsonDecode(response.body);
}
class _AmbulanceEditPageState extends State<AmbulanceEditPage> {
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
                      width: 430,
                      height: 137,
                      decoration: const BoxDecoration(
                          color: Color(0xff735353),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(top: 25, right: 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back_rounded, size: 40, color: Colors.white,),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(builder: (context) => AmbulancePage()),
                                  // );
                                },
                              ),
                              SizedBox(width: 280,),
                              IconButton(
                                icon: Icon(Icons.add, size: 40, color: Colors.white,),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => AmbulanceRegisterPage(
                                      hID: widget.hID,
                                    )),
                                  );
                                },
                              ),
                            ],
                          ),

                          SizedBox(height: 30,),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Ambulance',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),
                  SizedBox(height: 20,),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Text(
                            'Drivers',
                            style: TextStyle(color: Color(0xffEEE9F2), fontSize: 28, fontWeight: FontWeight.bold),
                          ),
                  ),
                        SizedBox(width: 255,),



                  SingleChildScrollView(
                    child: Container(
                      height:700 ,
                      child: FutureBuilder(
                       future: getData(),
                       builder: (context,snapshot) {
                         if (snapshot.hasData) {
                        return ListView.builder(
                          itemCount: snapshot.data.length,
                          itemBuilder: (context,index){
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8.0, left: 15, right: 15),
                              child: Container(
                                width: 390,
                                height: 90,
                                color: Colors.white,
                                // padding: EdgeInsets.only(left:8),
                                child:ListTile(
                                  leading:
                             Container(
                                    height: 70,
                                    width: 96,
                                    color: Colors.grey,
                                    child: Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}",),
                                    ),),
                                title:                                //
                                      Text(snapshot.data![index]['name'],
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                  subtitle:
                                                Text(snapshot.data![index]['vhcl_no'],
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16,),),



                                ),



                                // Row(
                                //   children: [
                                //     Padding(
                                //       padding: const EdgeInsets.only(left: 5),
                                //       child: Container(
                                //         height: 70,
                                //         width: 96,
                                //         color: Colors.grey,
                                //         child: Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}",),
                                //         ),),
                                //     ),
                                //     Row(
                                //       children: [
                                //         Container(
                                //
                                //           color: Colors.white,
                                //           padding: EdgeInsets.only(left: 20),
                                //           child: Column(
                                //             mainAxisAlignment: MainAxisAlignment.start,
                                //             crossAxisAlignment: CrossAxisAlignment.start,
                                //             children: [
                                //               SizedBox(height: 20,),
                                //               Text(snapshot.data![index]['name'],
                                //                 style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                //               SizedBox(height: 5,),
                                //
                                //               Text(snapshot.data![index]['vhcl_no'],
                                //                 style: TextStyle(color: Color(0xff000000), fontSize: 16,),),
                                //             ],
                                //           ),
                                //         ),
                                //         Padding(
                                //           padding: const EdgeInsets.only(left: 140, bottom: 30),
                                //           child: Icon(Icons.close, size: 30,),
                                //         )
                                //       ],
                                //     ),
                                //   ],
                                //
                                // ),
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


