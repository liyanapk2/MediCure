import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctor1.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldradd.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfl.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:http/http.dart';
import 'package:url_launcher/url_launcher.dart';

import '../USER/location/map.dart';
import '../widgets/custLottie.dart';



class ViewEmergencyByDoctor extends StatefulWidget {
  var did;
  ViewEmergencyByDoctor({Key? key,required this.did}) : super(key: key);

  @override
  State<ViewEmergencyByDoctor> createState() => _ViewEmergencyByDoctorState();
}


class _ViewEmergencyByDoctorState extends State<ViewEmergencyByDoctor> {
  var name=TextEditingController();
  var eid;
  var flag;
  var hos,place,phone;

  Future<void> _refresh() async {
    // Call your API or update your data source here
    setState(() {
    });
  }


  Future<dynamic> getData() async {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    print(formattedDate);
    var data={
     // 'did':widget.did,
      'date':formattedDate.toString()
    };
    var response = await post(Uri.parse('${Con.url}/viewEmergency.php'),body: data);
    print(response.body);
    // var res=jsonDecode(response.body)[0]['msg'];
    var res2=jsonDecode(response.body)[0]['result'];
    // print('msg is : $res');
    print('result is : $res2');
    res2=="success"
        ?flag=1
        :flag=0;
    return jsonDecode(response.body);

  }
  Future<dynamic> getHospital() async {

    var data={
      // 'did':widget.did,
      'eid':eid
    };
    var response = await post(Uri.parse('${Con.url}/getAcceptedHos.php'),body: data);
    print(response.body);
    // var res=jsonDecode(response.body)[0]['msg'];
    var res2=jsonDecode(response.body)[0]['result'];
    hos=jsonDecode(response.body)[0]['hos'];
     place=jsonDecode(response.body)[0]['place'];
     phone=jsonDecode(response.body)[0]['phone'];
    // print('msg is : $res');
    print('result is : $res2');
    res2=="success"
        ?flag=1
        :flag=0;
    return jsonDecode(response.body);

  }

  @override
  void initState(){
    super.initState();
    getData();

  }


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
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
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
                                icon: Icon(Icons.arrow_back_rounded, size: 30, color: Colors.white,),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                                  // );
                                },
                              ),

                              // IconButton(
                              //   icon: Icon(Icons.add, size: 35, color: Colors.white,),
                              //   onPressed: () {
                              //
                              //
                              //     }
                              //
                              //
                              // ),

                            ],
                          ),
                          SizedBox(height: 10,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              'Emergency Notification',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.all(15.0),
                  //   child: TextFormField(
                  //     decoration:const InputDecoration(
                  //         hintText: 'Search Doctor',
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
                  // Padding(
                  //   padding: const EdgeInsets.only (left: 8.0),
                  //   child: const Text(
                  //     'Doctors',
                  //     style: TextStyle(color: Color(0xffEEE9F2), fontSize: 24, fontWeight: FontWeight.bold),
                  //   ),
                  // ),
                  Container(
                    height:700 ,
                    child: FutureBuilder(
                        future: getData(),
                        builder: (context,snapshot) {

                          if(snapshot.hasError)print('Error:${snapshot.error}');
                          print('Inside emergency list: ${snapshot.hasData}');
                          if(!snapshot.hasData) {
                            return const Center(child: Text('No Data..'),);
                          }
                          return flag==0?lottieNothing():
                          ListView.builder(
                            itemCount: snapshot.data.length,
                            itemBuilder: (context,index){
                              eid=snapshot.data[index]['eid'];
                              return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Container(
                                    height: 175,
                                    child: Column(
                                      children: [
                                        ListTile(
                                          title:Text('Message: ${snapshot.data[index]['msg']}',
                                            style: TextStyle(color: Colors.white),),
                                          subtitle:InkWell(
                                              onTap: (){
                                                var mapLat;
                                                mapLat=double.parse(snapshot.data[index]['lati']);
                                                var mapLong;
                                                mapLong=double.parse(snapshot.data[index]['longi']);

                                                MapUtils.openMap(mapLat,mapLong);

                                              },
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Location: ${snapshot.data[index]['loc']}',
                                                    style: TextStyle(color: Colors.red),
                                                  ),
                                                  Text(
                                                    '${snapshot.data[index]['date']}',
                                                    style: TextStyle(color: Colors.white),
                                                  ),
                                                  Text(
                                                    'UserID: # ${snapshot.data[index]['userID']}',
                                                    style: TextStyle(color: Colors.white),
                                                  ),
                                                  Visibility(
                                                    visible:
                                                    snapshot.data[index]['status']!='Accepted'?
                                                    false:true,
                                                    child: ButtonBar(
                                                       children: [
                                                        OutlinedButton(onPressed: (){
                                                          getHospital();
                                                          showDialog(context: context, builder: (context){
                                                            return AlertDialog(

                                                              title: Text('Emergency Case'),
                                                              content: Column(
                                                                children: [
                                                                  Text(hos),
                                                                  Text(place),
                                                                  Text(phone),
                                                                ],
                                                              ),
                                                            );
                                                          });


                                                        }, child: Text('Case Attended ! Click to view Details.. '))
                                                      ],
                                                    ),
                                                   )
                                                 ],
                                              )
                                          ),

                                          // trailing: IconButton(
                                          //   onPressed: (){
                                          //     showDialog(context: context, builder: (context){
                                          //       return AlertDialog(
                                          //         icon: Icon(Icons.phone,color: Colors.white,),
                                          //         content: Text('Make a Call'),
                                          //         actions: [
                                          //           TextButton(onPressed: (){
                                          //             Uri launchUri = Uri(scheme: 'tel', path: snapshot.data[index]['phn_no']);
                                          //             launchUrl(launchUri);
                                          //             Navigator.pop(context);
                                          //
                                          //           }, child: Text('sure')),
                                          //           TextButton(onPressed: (){
                                          //             Navigator.pop(context);
                                          //           }, child: Text('cancel'))
                                          //         ],
                                          //       );
                                          //     });
                                          //
                                          //   },
                                          //   icon: Icon(Icons.phone),
                                          // ),
                                        ),
                                        // ButtonBar(
                                        //   children: [
                                        //     OutlinedButton(onPressed: (){
                                        //
                                        //     }, child: Text('Accept'))
                                        //   ],
                                        // )
                                      ],
                                    ),
                                  )
                              );
                            },

                          );
                        }



                    ),
                  ),
                ],
              ),
            )
        ),
      ),
    );
  }
}


