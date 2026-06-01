import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Blood/blood2.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/online.dart';

import '../../widgets/custLottie.dart';

class AcceptedOnlineBookings extends StatefulWidget {
  AcceptedOnlineBookings({Key? key, required this.logID})
      : super(key: key);
  var logID, type,hID,pid;
  @override
  State<AcceptedOnlineBookings> createState() => _AcceptedOnlineBookingsState();
}

class _AcceptedOnlineBookingsState extends State<AcceptedOnlineBookings> {
  var flag = 0;
  var drid;
  var t1,t2;
  Future<dynamic> getBookings() async {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    print(formattedDate);
    var data={
      'uid':widget.logID,
      'date':formattedDate,
    };
    var response = await post(Uri.parse('${Con.url}/acceptedOnlineBooking.php'),body: data);
    print(response.body);

    jsonDecode(response.body)[0]['result']=='success'
        ?flag=1
        :flag=0;
    return jsonDecode(response.body);


  }Future<dynamic> getshift() async {
    var data={
      'drid':drid
    };
    var response = await post(Uri.parse('${Con.url}/getshift.php'),body: data);
    print(response.body);
    t1=jsonDecode(response.body)['time1'].toString();
    t2=jsonDecode(response.body)['time2'].toString();
    jsonDecode(response.body)['result']=='success'
        ?flag=1
        :flag=0;
    return jsonDecode(response.body);


  }

  @override
  void initState(){
    super.initState();
    print(widget.hID);
    print(widget.logID);
    print(widget.type);
    print(widget.pid);
  }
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
            child: ListView(
              children: [
                Container(
                    width: 430,
                    height: 137,
                    decoration: const BoxDecoration(
                        color: Color(0xffC8C8D3),
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(70))),
                    padding: EdgeInsets.only(
                      top: 25,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.arrow_back_rounded,
                                size: 40,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(builder: (context) => UserHomePage()),
                                // );
                              },
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Text(
                            'Online Consultations Today',
                            style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 22,
                                fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    )),
                SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                ),
                Container(
                  height: 700,
                  child: FutureBuilder(
                      future: getBookings(),
                      builder: (context, snapshot) {
                        if (snapshot.hasError)
                          print('Error:${snapshot.error}');
                        print('Inside doctor list: ${snapshot.hasData}');
                        if (!snapshot.hasData) {
                          return const Center(
                            child: Text('No Data..'),
                          );
                        }
                        return flag == 0
                            ? lottieNothing()
                            :   ListView.builder(
                          itemCount: snapshot.data.length,
                          itemBuilder: (context,index){
                          //   var t1=snapshot.data![index]['time1'].toString();
                          //   var t2=snapshot.data![index]['time2'].toString();
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: InkWell(
                                onTap: (){
                                  // Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalDoctordetailPage(
                                  //     name: snapshot.data[index]['drname'],
                                  //     quali: snapshot.data[index]['qual'],
                                  //     spcl: snapshot.data[index]['deptName'],
                                  //
                                  //     phone: snapshot.data[index]['phn_no'],
                                  //     dID: snapshot.data[index]['docLogID'],
                                  //     hID: widget.hID
                                  //
                                  // )));
                                },
                                child: Container(
                                    height: 290,
                                    color: Colors.white,
                                    //  padding: EdgeInsets.only(left: 50),
                                    child: Row(
                                      children: [
                                        ConstrainedBox(
                                          constraints: BoxConstraints(
                                            minWidth: 80,
                                            minHeight: 260,
                                            maxWidth: 100,
                                            maxHeight: 264,
                                          ), child: Image.asset('assets/images/doctors/doc4.jpg', fit: BoxFit.cover),
                                        ),
                                        SizedBox(width: 10,),
                                        Container(
                                          height: 350,
                                          child: Column(
                                            children: [
                                              SizedBox(height: 10,),
                                              Text('Booking ID : ${snapshot.data![index]['booking_id']}',
                                                style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                              SizedBox(height: 10,),
                                              Text('Patient Reg No: ${snapshot.data![index]['ptnt_id']}',
                                                style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                              SizedBox(height: 10,),
                                              Text('Patient Name: ${snapshot.data![index]['pname']}',
                                                style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                              SizedBox(height: 10,),
                                              Text('Appointment with : ${snapshot.data![index]['drname']}',
                                                style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                              SizedBox(height: 10,),
                                              Text('Department : ${snapshot.data![index]['dname']}',
                                                style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                              SizedBox(height: 10,),
                                              ButtonBar(
                                                children: [
                                                  ElevatedButton(onPressed: (){
                                                    drid=snapshot.data[index]['dr_id'];

                                                    getshift();
                                                    showDialog(context: context, builder: (context){
                                                      return AlertDialog(
                                                        title: Text('Time'),
                                                        content: Text('${t1} - ${t2}'),
                                                      );
                                                    });

                                                    setState(() {

                                                    });

                                                  }, child: Text('View Time')),
                                                  ElevatedButton(onPressed: (){

                                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>OnlinePage(
                                                      logID: widget.logID,bid:snapshot.data[index]['booking_id']
                                                    )));

                                                    setState(() {

                                                    });

                                                  }, child: Text('Consult')),

                                                ],
                                              )
                                              ,
                                            ],
                                          ),
                                        ),

                                      ],

                                    )


                                ),
                              ),
                            );
                          },

                        );
                      }),
                ),
              ],
            )));
  }
}
