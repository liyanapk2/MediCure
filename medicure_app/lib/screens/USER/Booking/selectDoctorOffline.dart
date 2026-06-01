import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Blood/blood2.dart';
import 'package:http/http.dart';

import '../../widgets/custLottie.dart';

class SelectDoctorOffline extends StatefulWidget {
  SelectDoctorOffline({Key? key, required this.logID, required this.type,required this.hID,required this.pid})
      : super(key: key);
  var logID, type,hID,pid;
  @override
  State<SelectDoctorOffline> createState() => _SelectDoctorOfflineState();
}

class _SelectDoctorOfflineState extends State<SelectDoctorOffline> {
  var flag = 0;
  var drid;
  Future<dynamic> getDoctors() async {
    var data={
      'hosptl_id':widget.hID
    };
    var response = await post(Uri.parse('${Con.url}/offlineDoctorList.php'),body: data);
    print(response.body);

    jsonDecode(response.body)[0]['result']=='success'
        ?flag=1
        :flag=0;
    return jsonDecode(response.body);


  }
  Future<dynamic> sendData() async {
    var data={
      'hid':widget.hID,
      'drid':drid,
      'type':widget.type,
      'userid':widget.logID,
      'pid':widget.pid,
      'date':DateTime.now().toString(),


    };
    var response = await post(Uri.parse('${Con.url}/bookingRequest.php'),body: data);
    print(response.body);
    print(response.statusCode);

    if(jsonDecode(response.body)['result']=='Success'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booking Request Send ...')));
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>UserHomePage(logID: widget.logID)));


    }
    else
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to book...')));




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
                              'Choose your Doctor ',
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
                  SingleChildScrollView(
                    child: Container(
                      height: 700,
                      child: FutureBuilder(
                          future: getDoctors(),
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
                                drid=snapshot.data[index]['docLogID'];
                                var t1=snapshot.data![index]['time1'].toString();
                                var t2=snapshot.data![index]['time2'].toString();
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
                                        height: 185,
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
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  SizedBox(height: 10,),
                                                  Text(snapshot.data![index]['drname'],
                                                    style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                                  SizedBox(height: 10,),
                                                  Text(snapshot.data![index]['deptName'],
                                                    style: TextStyle(color: Color(0xff000000), fontSize: 16,),),
                                                  SizedBox(height: 10,),
                                                  Text('${t1}. - ${t2}',
                                                    style: TextStyle(color: Color(0xff000000), fontSize: 16,),),
                                                  SizedBox(height: 10,),
                                                  ElevatedButton(onPressed: (){
                                                    sendData();
                                                    setState(() {

                                                    });

                                                  }, child: Text('Book Now')),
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
                  ),
                ],
              ),
            )));
  }
}
