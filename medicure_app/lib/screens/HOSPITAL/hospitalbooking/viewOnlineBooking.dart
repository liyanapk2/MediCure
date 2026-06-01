import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Blood/blood2.dart';
import 'package:http/http.dart';

import '../../widgets/custLottie.dart';

class ViewOnlineBooking extends StatefulWidget {
 // OnlineBookingsPage({Key? key, required this.logID, required this.type,required this.hID,required this.pid})
  ViewOnlineBooking({Key? key,required this.hID})
      : super(key: key);
  var logID, type,hID,pid;
  @override
  State<ViewOnlineBooking> createState() => _ViewOnlineBookingState();
}

class _ViewOnlineBookingState extends State<ViewOnlineBooking> {
  var flag = 0;
  var bid;
  var status;
  var meet=TextEditingController();
  Future<void> _refresh() async {
    // Call your API or update your data source here
    setState(() {
      getBooking();
    });
  }
  Future<dynamic> getBooking() async {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    print(formattedDate);
    var data={
      'hid':widget.hID,
      'date':formattedDate,
    };
    var response = await post(Uri.parse('${Con.url}/getOnlineBooking.php'),body: data);
    print(response.body);

    jsonDecode(response.body)[0]['result']=='success'
        ?flag=1
        :flag=0;
    return jsonDecode(response.body);


  }
  Future<dynamic> sendData() async {
    var data={
      'bid':bid,
      'status':status,
      'link':meet.text


    };
    var response = await post(Uri.parse('${Con.url}/updateOnlineBookingStatus.php'),body: data);
    print(response.body);
    print(response.statusCode);

    if(jsonDecode(response.body)['result']=='success'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(' Booking $status  ...')));
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HospitalHomePage(logID: widget.logID)));
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);


    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update booking status...')));
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);
      // Navigator.pushReplacement(context, MaterialPageRoute(
      //     builder: (context) => HospitalHomePage(logID: widget.logID)));
    }



  }
  @override
  void initState(){
    super.initState();
    print(widget.hID);
    getBooking();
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
            child: RefreshIndicator(
              onRefresh: _refresh,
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
                              'Online Bookings ',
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
                        future: getBooking(),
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
                              // drid=snapshot.data[index]['docLogID'];
                               bid=snapshot.data[index]['booking_id'];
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
                                      height: 300,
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
                                            height: 280,
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(height: 10,),
                                                Text('Booking No. : ${snapshot.data![index]['booking_id']}',
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16, ),),
                                                SizedBox(height: 10,),
                                                Text('Patient Reg No. : ${snapshot.data![index]['ptnt_id']}',
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16, ),),
                                                SizedBox(height: 10,),
                                                Text('Patient Name. : ${snapshot.data![index]['pname']}',
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16, ),),
                                                SizedBox(height: 10,),
                                                Text('Contact No. : ${snapshot.data![index]['phn_no']}',
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16, ),),
                                                SizedBox(height: 10,),
                                                Text('Doctor : ${snapshot.data![index]['drname']}',
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16, ),),
                                                SizedBox(height: 10,),
                                                Text('Department : ${snapshot.data![index]['dname']}',
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16, ),),
                                                SizedBox(height: 10,),
                                                ButtonBar(
                                                  children: [
                                                    ElevatedButton(onPressed: (){
                                                      status='accepted';
                                                      showDialog(
                                                          context: context,
                                                          builder: (context){
                                                            return AlertDialog(
                                                              title: Text('Meet link '),
                                                              content:TextFormField(
                                                                controller: meet,
                                                                keyboardType: TextInputType.text,
                                                                decoration: InputDecoration(
                                                                  hintText: 'Enter meet link'
                                                                ),

                                                              ) ,
                                                              actions: [
                                                                TextButton(
                                                                    onPressed: (){
                                                                      meet.text.isNotEmpty?
                                                                      sendData():
                                                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(' Meet Link not specified')));


                                                                    }, child: Text('sumbit'))
                                                              ],
                                                            );
                                                          }
                                                      );


                                                    }, child: Text('Accept')),
                                                    ElevatedButton(onPressed: (){
                                                      status='declined';
                                                      sendData();
                                                    }, child: Text('Decline')),


                                                  ],
                                                )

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
              ),
            )));
  }
}
