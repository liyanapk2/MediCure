import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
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
import 'package:url_launcher/url_launcher.dart';

import '../USER/Blood/blood.dart';
import '../USER/Booking/bookiingHome.dart';
import '../USER/Emergency/done.dart';
import '../USER/Notification/notification.dart';
import '../auth/login.dart';
import '../widgets/custLottie.dart';
import 'markOnlineShift.dart';

class MyOnlineSchedules extends StatefulWidget {
  var logID;
  MyOnlineSchedules({Key? key, required this.logID}) : super(key: key);

  @override
  State<MyOnlineSchedules> createState() => _MyOnlineSchedulesState();
}

class _MyOnlineSchedulesState extends State<MyOnlineSchedules> {
  var flag;
  Future<void> _refresh() async {
    // Call your API or update your data source here
    setState(() {});
  }

  Future<dynamic> getData() async {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    print(formattedDate);
    var data = {
      'dr_id': widget.logID,
      'date': formattedDate.toString()
    };
    var response =
        await post(Uri.parse('${Con.url}/getMyOnlineSchedule.php'), body: data);
    print(response.body);

    // var res=jsonDecode(response.body)[0]['msg'];
    var res2 = jsonDecode(response.body)[0]['result'];
    // print('msg is : $res');
    print('result is : $res2');
    res2 == "success" ? flag = 1 : flag = 0;
    return jsonDecode(response.body);
  }
  // Future<dynamic> getOfflineShift() async {
  //   var data={
  //     'dr_id':widget.logID,
  //   };
  //   var response = await post(Uri.parse('${Con.url}/getMyOfflineShift.php'),body: data);
  //   print(response.body);
  //
  //   if (response.statusCode == 200) {
  //     if (jsonDecode(response.body)['result'] == 'success') {
  //       offline1=jsonDecode(response.body)['time1'];
  //       offline2=jsonDecode(response.body)['time2'];
  //
  //       print(offline1);
  //       print(offline2);
  //       return jsonDecode(response.body);
  //     } else
  //       Center(
  //         child: Text('Nothing to show'),
  //       );
  //   } else
  //     throw Exception('Unable to load Data');
  // }

  @override
  void initState() {
    super.initState();
    print(widget.logID);
    // getOnlineShift();
    // getOfflineShift();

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
            child: FutureBuilder(
                future: getData(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) print('Error:${snapshot.error}');
                  print('Inside emergency list: ${snapshot.hasData}');
                  if (!snapshot.hasData) {
                    return const Center(
                      child: Text('No Data..'),
                    );
                  }
                  return flag == 0
                      ? lottieNothing()
                      : RefreshIndicator(
                          onRefresh: _refresh,
                          child: ListView.builder(
                            itemCount: snapshot.data.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Container(
                                    height: 250,
                                    child: Column(
                                      children: [
                                        ListTile(
                                          title: Text(
                                            '\nBookingID : #${snapshot.data[index]['bookingID']}',
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                          subtitle: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                '\nPatientID: #${snapshot.data[index]['ptntID']}',
                                                style: TextStyle(
                                                    color: Colors.red),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text(
                                                'MeetLink: ',
                                                style: TextStyle(
                                                    color: Colors.white),
                                              ),
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text(
                                                ' ${snapshot.data[index]['meetLink']}',
                                                style: TextStyle(
                                                    color: Colors.white),
                                              ),
                                            ],
                                          ),
                                        ),
                                        ButtonBar(
                                          children: [
                                            OutlinedButton(
                                                onPressed: () async {
                                                  final Uri uri = Uri(
                                                      scheme: "https",
                                                      host: 'meet.google.com');
                                                  if (await launchUrl(uri,
                                                      mode: LaunchMode
                                                          .externalApplication)) {
                                                    throw "can't launch url";
                                                  }
                                                },
                                                child: Text('Join the Meet'))
                                          ],
                                        ),
                                        Divider()
                                      ],
                                    ),
                                  ));
                            },
                          ),
                        );
                }),
          ),
        ),
      ),
    );
  }
}
