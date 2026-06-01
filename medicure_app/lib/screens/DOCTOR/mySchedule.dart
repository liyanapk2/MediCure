import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/DOCTOR/markOfflineShift.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDept.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDoctor.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showOnlineShift.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hsptlblood.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambulance.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/hospitalbooking.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctorlist.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalprofile/hospitalprfl2.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalprofile/hospitalprofile1.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/online.dart';
import 'package:http/http.dart';

import '../USER/Blood/blood.dart';
import '../USER/Booking/bookiingHome.dart';
import '../USER/Emergency/done.dart';
import '../USER/Notification/notification.dart';
import '../auth/login.dart';
import 'markOnlineShift.dart';

class MySchedule extends StatefulWidget {
  var logID;
  MySchedule({Key? key, required this.logID}) : super(key: key);

  @override
  State<MySchedule> createState() => _MyScheduleState();
}

class _MyScheduleState extends State<MySchedule> {
  var online1='',offline1='';
  var online2='',offline2='';

  Future<void> _refresh() async {
    // Call your API or update your data source here
    setState(() {
      getOnlineShift();
      getOfflineShift();
    });
  }
  Future<dynamic> getOnlineShift() async {
    var data={
      'dr_id':widget.logID,
    };
    var response = await post(Uri.parse('${Con.url}/getMyOnlineShift.php'),body: data);
    print(response.body);

    if (response.statusCode == 200) {
      if (jsonDecode(response.body)['result'] == 'success') {
         online1=jsonDecode(response.body)['time1'];
         online2=jsonDecode(response.body)['time2'];

        print(online1);
        print(online2);
        return jsonDecode(response.body);
      } else
        Center(
          child: Text('Nothing to show'),
        );
    } else
      throw Exception('Unable to load Data');
  }
  Future<dynamic> getOfflineShift() async {
    var data={
      'dr_id':widget.logID,
    };
    var response = await post(Uri.parse('${Con.url}/getMyOfflineShift.php'),body: data);
    print(response.body);

    if (response.statusCode == 200) {
      if (jsonDecode(response.body)['result'] == 'success') {
         offline1=jsonDecode(response.body)['time1'];
         offline2=jsonDecode(response.body)['time2'];

          print(offline1);
          print(offline2);
        return jsonDecode(response.body);
      } else
        Center(
          child: Text('Nothing to show'),
        );
    } else
      throw Exception('Unable to load Data');
  }


  @override
  void initState() {
    super.initState();
print(widget.logID);
    getOnlineShift();
    getOfflineShift();

    setState(() {});

    print("Inside doctor Home ${widget.logID}");
    // _isMarked = List.generate(len ?? 50, (index) => false);
  }

  // List<String> popups = [
  //   'Schedule',
  //   'Help',
  //   'Logout'
  // ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // body: _pages[_selectedIndex],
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
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: Text(
                      'My Schedules',
                      style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 25,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 150,
                  ),
                  Center(
                    child: Text('My Online Schedule: ',
                      style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  online1==''&&online2==''?Center(child: Text('Not Yet Marked Online Schedule')):Center(child: Text('${online1}  - ${online2}')),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: Text('My Offline Schedule: ',
                      style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  offline1==''&&offline2==''?Center(child: Text('Not Yet Marked Online Schedule')):Center(child: Text('${offline1}  - ${offline2}')),

                  SizedBox(
                    height: 20,
                  ),

                  Align(
                    alignment: Alignment.bottomCenter,
                    child: ElevatedButton(
                        onPressed: () {
                          showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text('Mark Schedule of ? '),
                                  content: Container(
                                    height: 150,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        OutlinedButton(
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          MarkOnlineShift(
                                                              logID: widget
                                                                  .logID)));
                                            },
                                            child: Text('Online')),
                                        OutlinedButton(
                                            onPressed: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          MarkOfflineShift(
                                                            logID: widget.logID,
                                                          )));
                                            },
                                            child: Text('Offline')),
                                      ],
                                    ),
                                  ),
                                );
                              });
                        },
                        child: Text('Mark  Shift')),
                  ),

                  // Center(
                  //   child: Container(
                  //     height: 150,
                  //     color: Colors.white,
                  //     child: Center(child: Text('Nothing to Show')),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
