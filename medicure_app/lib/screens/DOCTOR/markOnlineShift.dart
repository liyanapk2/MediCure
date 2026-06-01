import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medicure_app/connect/connect.dart';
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

class MarkOnlineShift extends StatefulWidget {
  var logID;
  MarkOnlineShift({Key? key, required this.logID}) : super(key: key);
  var name;
  var place;
  var pin;
  var phone;
  var email;
  @override
  State<MarkOnlineShift> createState() => _MarkOnlineShiftState();
}

class _MarkOnlineShiftState extends State<MarkOnlineShift> {
  // var NameCtrlr = TextEditingController();
  // var placeCtrlr = TextEditingController();
  // var pinCtrlr = TextEditingController();
  // var phoneCtrlr = TextEditingController();
  // var emailCtrlr = TextEditingController();
  var selectedItemId;
  var docID;
  var choice;
  //var len;
  var shiftID;
  List<bool> _isMarked = [];
  Future<dynamic> getData() async {
    // var data={
    //   'hosptl_id':widget.hID,
    // };
    var response = await get(Uri.parse('${Con.url}/viewOnlineShift.php'));
    print(response.body);

    if (response.statusCode == 200) {
      if (jsonDecode(response.body)[0]['result'] == 'success') {
        // len=jsonDecode(response.body).length;

      //  print(len);
        return jsonDecode(response.body);
      } else
        Center(
          child: Text('Nothing to show'),
        );
    } else
      throw Exception('Unable to load Data');
  }

  Future<dynamic> mark() async {
    var data = {
      'dr_id': widget.logID,
      'shift_id': selectedItemId.toString(),
      'date': DateTime.now().toString()
    };
    var response = await post(Uri.parse('${Con.url}/markOnlineDrSchedule.php'),
        body: data);
    print(response.body);

    if (response.statusCode == 200) {
      if (jsonDecode(response.body)['result'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Scheduled !')),
        );
        Navigator.pop(context);
        Navigator.pop(context);
        return jsonDecode(response.body);
      } else
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to Schedule !')),
        );
    } else
      throw Exception('Unable to load Data');
  }

  @override
  void initState() {
    super.initState();
    docID = widget.logID;
    getData();

    setState(() {});

    print("Inside userHome ${docID}");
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
            padding: const EdgeInsets.all(10.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    'Choose your Online Shift:',
                    style: TextStyle(
                        color: Color(0xffffffff),
                        fontSize: 25,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    height: 500,
                    child: FutureBuilder(
                        future: getData(),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            return ListView.builder(
                              itemCount: snapshot.data.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.only(
                                      top: 10, bottom: 20.0),
                                  child: InkWell(
                                    onTap: () {},
                                    child: Container(
                                      width: 390,
                                      height: 125,
                                      // color: Colors.white,
                                      // padding: EdgeInsets.only(left:8),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          // Container(
                                          //   height: 90,
                                          //   width: 96,
                                          //   color: Colors.grey,
                                          //   child: Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
                                          //     fit: BoxFit.cover,
                                          //   ),
                                          // ),
                                          ListTile(
                                            leading: Icon(Icons.schedule,
                                                size: 35, color: Colors.white),
                                            title: Text(
                                              'Shift ${index + 1} ',
                                              style: TextStyle(
                                                  color: Color(0xff3f1a19),
                                                  fontSize: 25,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            subtitle: Text(
                                              '${snapshot.data![index]['time1']} - ${snapshot.data![index]['time2']}',
                                              style: TextStyle(
                                                  color: Color(0xffffffff),
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            trailing: Radio(
                                              onChanged: (val) {
                                                setState(() {
                                                  selectedItemId = val;
                                                });
                                                print(selectedItemId);
                                              },
                                              value: snapshot.data[index]['id'],
                                              groupValue: selectedItemId,
                                            ),
                                          ),

                                          // Switch(
                                          //     value: _isMarked[index],
                                          //     onChanged: (value) {
                                          //       print(value);
                                          //       setState(() {
                                          //         _isMarked[index] = value;
                                          //       });
                                          //       print(_isMarked[index]);
                                          //       print('the shift id is :');
                                          //       print(snapshot.data[index]
                                          //           ['id']);
                                          //       shiftID = snapshot
                                          //           .data[index]['id'];
                                          //       print(
                                          //           'shiftID:${snapshot.data[index]['id']}');
                                          //       // if(_isMarked[index]){
                                          //       //   mark();
                                          //       //
                                          //       // }
                                          //
                                          //       //   else
                                          //       //    unMark();
                                          //     }
                                          //     )
                                          //     ),
                                          SizedBox(
                                            height: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          } else {
                            return Center(child: Text('No Shifts Found...'));
                          }
                          ;
                        }),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: ElevatedButton(
                        onPressed: () {
                          selectedItemId.isNotEmpty?mark():ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text('choose your shift')));
                          setState(() {

                          });
                        },
                        child: Text('Mark Shift')),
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
