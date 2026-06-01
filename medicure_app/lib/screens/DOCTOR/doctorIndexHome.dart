import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/DOCTOR/doctorHome.dart';
import 'package:medicure_app/screens/DOCTOR/markOfflineShift.dart';
import 'package:medicure_app/screens/DOCTOR/markOnlineShift.dart';
import 'package:medicure_app/screens/DOCTOR/myOfflineSchedule.dart';
import 'package:medicure_app/screens/DOCTOR/mySchedule.dart';
import 'package:medicure_app/screens/DOCTOR/myonlineSchedules.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDept.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDoctor.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showOfflineShift.dart';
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
import 'markOnlineSchedule.dart';

class DoctorIndexHome extends StatefulWidget {
  var logID;
  DoctorIndexHome({Key? key,required this.logID}) : super(key: key);

  @override
  State<DoctorIndexHome> createState() => _DoctorIndexHomeState();
}

class _DoctorIndexHomeState extends State<DoctorIndexHome> {

  int _currentIndex = 0;


  void _onItemTapped(int index) {
   setState(() {
        _currentIndex = index;
      });
  }


  // Future<dynamic> getData() async {
  //   var data={
  //     'hsptlloginID':docID.toString()
  //   };
  //   var response= await post(Uri.parse('${Con.url}/getProfileDataHsptl.php'),body: data);
  //   print(response.body);
  //
  //   return jsonDecode(response.body);
  // }
  //
  // Future<void> sendData() async {
  //   var data={
  //
  //     "name":NameCtrlr.text,
  //     "place":placeCtrlr.text,
  //     "pin":pinCtrlr.text,
  //     "phone":phoneCtrlr.text,
  //     "email":emailCtrlr.text,
  //   };
  //
  //   var response= await get(Uri.parse('${Con.url}/hsptledit.php'));
  //   print(response.body);
  // }
  @override
  void initState(){
    super.initState();
   print(widget.logID);
    print("Inside userHome ${widget.logID}");
   // getData();
    setState(() {

    });
  }
  // List<String> popups = [
  //   'Schedule',
  //   'Help',
  //   'Logout'
  // ];
  @override
  Widget build(BuildContext context) {
    Widget? body;
    switch (_currentIndex) {
      case 0:
        body = DoctorHome(
          logID: widget.logID,
        );
        break;
      case 1:
        body = MyOnlineSchedules(logID: widget.logID);
        break;
      case 2:
        body = MyOfflineSchedules(logID: widget.logID);
        break;
        case 3:
        body =MySchedule(logID: widget.logID);
        //     MarkOnlineShift(
        //   logID:widget.logID ,
        // );
        break;
    }
    return SafeArea(
      child: Scaffold(
        // body: _pages[_selectedIndex],
        body: body,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onItemTapped,
          selectedItemColor:Colors.red,
          unselectedItemColor: Color(0xff3f1a19),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.list_alt),
              label: 'Online',
            ), BottomNavigationBarItem(
              icon: Icon(Icons.list),
              label: 'Offline',

            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.schedule),
              label: 'Schedule',

            ),

          ],

        ),

      ),
    );
  }

}
