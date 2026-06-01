import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/Online2.dart';
import 'package:http/http.dart';

import 'Booking3.dart';
import 'booking2.dart';
import 'deptlist.dart';


class BookingPage extends StatefulWidget {
  const BookingPage({Key? key}) : super(key: key);

  @override
  State<BookingPage> createState() => _BookingPageState();
}
Future<dynamic> getData() async {
  var response= await get(Uri.parse('${Con.url}/hsptlList.php'));
  print(response.body);
  // print(jsonDecode(response.body)['hsptl_name']) ;
  // hospital=jsonDecode(response.body)['hsptl_name'];

  return jsonDecode(response.body);
}

class _BookingPageState extends State<BookingPage> {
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
                      padding: EdgeInsets.only(top: 25, right: 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                          SizedBox(height: 25,),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Booking',
                              style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.all(15.0),
                  //   child: TextFormField(
                  //     decoration:const InputDecoration(
                  //         hintText: 'Search Hospital',
                  //         filled: true, fillColor: Colors.white,
                  //         suffixIcon: Icon(Icons.search),
                  //         border: OutlineInputBorder(
                  //             borderSide: BorderSide()
                  //
                  //         )
                  //     ),
                  //   ),
                  // ),

                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.only (left: 8.0),
                    child: const Text(
                      'Select Hospital',
                      style: TextStyle(color: Color(0xffEEE9F2), fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SingleChildScrollView(
                    child: Container(
                      height:700 ,
                      child: FutureBuilder(
                        future: getData(),
                        builder: (context,snapshot) {
                         if (snapshot.hasData) {
                           return
                             ListView.builder(
                               itemCount: 6,
                               itemBuilder: (context, index) {
                                 return Padding(
                                   padding: const EdgeInsets.only(bottom: 8.0, left: 15, right: 15),
                                   child: Container(
                                     width: 390,
                                     height: 70,
                                     color: Colors.white,
                                     // padding: EdgeInsets.only(left:8),
                                     child: Row(
                                       children: [
                                         Container(
                                           height: 70,
                                           width: 96,
                                           color: Colors.grey,
                                           child: Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
                                         ),),
                                         Expanded(
                                           child: InkWell(
                                             onTap: () {
                                               Navigator.push(context,
                                                   MaterialPageRoute(
                                                       builder: (context) =>
                                                           BookingDrDeptListPage()));
                                             },
                                             child: Container(

                                               color: Colors.white,
                                               padding: EdgeInsets.only(
                                                   left: 40, top: 10),
                                               child: Column(
                                                 mainAxisAlignment: MainAxisAlignment
                                                     .start,
                                                 crossAxisAlignment: CrossAxisAlignment
                                                     .start,
                                                 children: [
                                                   Text(snapshot.data![index]['hsptl_name'],
                                                     style: TextStyle(
                                                         color: Color(
                                                             0xff000000),
                                                         fontSize: 20,
                                                         fontWeight: FontWeight
                                                             .bold),),
                                                   SizedBox(height: 5,),
                                                   Text(snapshot.data![index]['place'],
                                                     style: TextStyle(
                                                       color: Color(0xff000000),
                                                       fontSize: 16,),),
                                                 ],
                                               ),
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


