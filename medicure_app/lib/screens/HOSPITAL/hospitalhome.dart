import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/emergency/viewEmergency.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDept.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDoctor.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showOnlineShift.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hsptlblood.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambulance.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/hospitalbooking.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/viewOfflineBooking.dart';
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
import 'hospitalSchedule/showOfflineShift.dart';
import 'hospitalbooking/viewOnlineBooking.dart';

class HospitalHomePage extends StatefulWidget {
  var logID;
  HospitalHomePage({Key? key, required this.logID}) : super(key: key);
  var name;
  var place;
  var pin;
  var phone;
  var email;
  @override
  State<HospitalHomePage> createState() => _HospitalHomePageState();
}

class _HospitalHomePageState extends State<HospitalHomePage> {
  var NameCtrlr = TextEditingController();
  var placeCtrlr = TextEditingController();
  var pinCtrlr = TextEditingController();
  var phoneCtrlr = TextEditingController();
  var emailCtrlr = TextEditingController();
  var hsptlID;
  var choice;
  Future<void> _refresh() async {
    // Call your API or update your data source here
    setState(() {
      getData();
    });
  }
  Future<dynamic> getData() async {
    var data = {'hsptlloginID': hsptlID.toString()};
    var response =
        await post(Uri.parse('${Con.url}/getProfileDataHsptl.php'), body: data);
    print(response.body);

    return jsonDecode(response.body);
  }

  Future<void> sendData() async {
    var data = {
      "name": NameCtrlr.text,
      "place": placeCtrlr.text,
      "pin": pinCtrlr.text,
      "phone": phoneCtrlr.text,
      "email": emailCtrlr.text,
    };

    var response = await get(Uri.parse('${Con.url}/hsptledit.php'));
    print(response.body);
  }

  @override
  void initState() {
    super.initState();
    hsptlID = widget.logID;
    print("Inside userHome ${hsptlID}");
    getData();
    setState(() {});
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
            child: Stack(
              children: [
                Container(
                  width: 430,
                  height: 137,
                  decoration: const BoxDecoration(
                      color: Color(0xff735353),
                      borderRadius:
                          BorderRadius.only(bottomRight: Radius.circular(70))),
                  padding: EdgeInsets.only(top: 30, right: 0),
                  child: RefreshIndicator(
                    onRefresh: _refresh,
                    child: ListView(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Row(
                            children: [
                              Text(
                                'MediCure',
                                style: TextStyle(
                                    color: Color(0xffFFFFFF),
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(width: 60),
                              // IconButton(
                              //   icon: Icon(
                              //     Icons.notifications,
                              //     size: 30,
                              //     color: Colors.white,
                              //   ),
                              //   onPressed: () {
                              //     Navigator.push(
                              //       context,
                              //       MaterialPageRoute(
                              //           builder: (context) => Notificationpage()),
                              //     );
                              //   },
                              // ),
                              SizedBox(
                                width: 60,
                              ),
                              PopupMenuButton(
                                onSelected: (String value) {
                                  switch (value) {
                                    case 'schedule':
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              title: Text(
                                                  'Choose the Schedule you are looking for ? '),
                                              content: Container(
                                                height: 150,
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    RadioListTile(
                                                        title: Text('Online'),
                                                        value: 'online',
                                                        groupValue: 'schedule',
                                                        onChanged: (val) {
                                                          Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder:
                                                                      (context) =>
                                                                          ShowOnlineShift()));
                                                        }),
                                                    RadioListTile(
                                                        title: Text('Offline'),
                                                        value: 'offline',
                                                        groupValue: 'schedule',
                                                        onChanged: (val) {
                                                          Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder:
                                                                      (context) =>
                                                                          ShowOfflineShift()));
                                                        })
                                                  ],
                                                ),
                                              ),
                                            );
                                          });
                                      // Navigator.push(context, MaterialPageRoute(builder: (context) => DepartmentPage_Schedule(hID: widget.logID)));
                                      break;
                                    case 'logout':
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => LoginPage()),
                                      );
                                      break;
                                    default:
                                      break;
                                  }
                                },
                                // icon: Icon(Icons.more_vert_sharp, color: Colors.white,size: 40,),
                                iconSize: 30,
                                // onSelected: (value) {
                                //   //print the selected option
                                //   print(value);

                                //Update the current choice.
                                //However, this choice won't be updated in body section since it's a Stateless widget.
                                // choice = value.toString();
                                //},
                                itemBuilder: (BuildContext context) {
                                  return [
                                    PopupMenuItem(
                                      value: 'schedule',
                                      child: Text('Schedule'),
                                      onTap: () {
                                        print('schedule pressed');
                                      },
                                    ),
                                    PopupMenuItem(
                                        onTap: () {
                                          print('logout pressed');
                                          // Implement your logout logic here
                                          // For example, clear user session and navigate to the login screen
                                          // AuthService().logout();
                                          //  Navigator.pushAndRemoveUntil(
                                          //    context,
                                          //    MaterialPageRoute(builder: (context) => LoginPage()),
                                          //        (Route<dynamic> route) => false,
                                          //  );
                                        },
                                        value: 'logout',
                                        child: Text('Logout')),
                                  ];
                                  // return popups.map((link) {
                                  //   return PopupMenuItem(
                                  //     onTap: (){
                                  //
                                  //     },
                                  //     value: link,
                                  //     child: Text(link),
                                  //   );
                                  // }).toList();
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Positioned(
                //   top: 100,
                //   left: 25,
                //   child: InkWell(
                //     onTap: (){
                //       sendData();
                //       Navigator.push(context, MaterialPageRoute(builder: (context)=>hospitalprofile2(
                //         name:NameCtrlr.text,
                //         place:placeCtrlr.text,
                //         pin:pinCtrlr.text,
                //         phone:phoneCtrlr.text,
                //         email:emailCtrlr.text,
                //       )));
                //      },
                //     child: Container(
                //       width: 360,
                //       height: 130,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(20),
                //         color:  Color(0xff000000),
                //       ),
                //       child: Padding(
                //         padding: const EdgeInsets.only(left: 30, top: 10),
                //         child: Column(
                //           mainAxisAlignment: MainAxisAlignment.start,
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           children: [
                //             Icon(Icons.person_pin, size: 40, color: Colors.white,),
                //
                //             SizedBox(height: 5,),
                //             Text('${widget.name}', style: TextStyle(color: Color(0xffFFFFFF), fontSize: 30, fontWeight: FontWeight.bold),),
                //             SizedBox(height: 3,),
                //             Text('${widget.place}', style: TextStyle(color: Color(0xffFFFFFF), fontSize: 20, ),),
                //
                //           ],
                //         ),
                //       ),
                //
                //     ),
                //   ),
                // ),
                SizedBox(
                  height: 20,
                ),

                SizedBox(
                  height: 90,
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                ),
                FutureBuilder(
                    future: getData(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (snapshot.hasData && snapshot.data.length == 0) {
                        return const Center(
                          child: Text('No Data Found'),
                        );
                      }

                      return Positioned(
                        top: 110,
                        left: 25,
                        child: Container(
                          width: 360,
                          height: 90,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Color(0xff000000),
                          ),
                          child: ListView.builder(
                            itemCount: snapshot.data.length,
                            itemBuilder: (context, index) {
                              List list = snapshot.data;
                              return Padding(
                                padding:
                                    const EdgeInsets.only(left: 15, top: 8),
                                child: ListTile(
                                  onTap: () {
                                    // Navigator.push(context, MaterialPageRoute(builder: (context)=>hospitalprofile2(
                                    //
                                    //   email:list[index]['email'] ,
                                    //   name:list[index]['name'] ,
                                    //   place:list[index]['place'] ,
                                    //   phone:list[index]['phone'] ,
                                    //   pin:list[index]['pin'] ,
                                    //
                                    //   hsptlloginID:hsptlID ,
                                    // )));
                                    // setState(() {
                                    //
                                    // });
                                    print(
                                        'hospital id inside onTap: ${hsptlID}');
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                hospitalprofile2(
                                                  hsptlloginID: hsptlID,
                                                )));
                                    setState(() {});
                                  },
                                  leading: Icon(
                                    Icons.person_pin,
                                    size: 40,
                                    color: Colors.white,
                                  ),
                                  title: Text(
                                    list[index]['name'],
                                    style: TextStyle(
                                        color: Color(0xffFFFFFF),
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  subtitle: Text(
                                    list[index]['place'],
                                    style: TextStyle(
                                      color: Color(0xffFFFFFF),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    }),
                Padding(
                  padding: const EdgeInsets.only(top: 210, left: 80),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ViewEmergencyNotification(
                                  hID: widget.logID)));
                    },
                    child: Container(
                      height: 80,
                      width: 250,
                      child: Image(
                        image: NetworkImage(
                            "https://barryustorage.blob.core.windows.net/article/top/31806___selected_1200.jpg?v=1/28/2020"),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 310, left: 20),
                  child: GridView(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 2,
                            crossAxisSpacing: 2,
                            childAspectRatio: 1),
                    children: [
                      Column(
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            color: Colors.grey,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            HospitalDoctorListPage(
                                              hID: widget.logID,
                                            )));
                              },
                              child: Image(
                                image: AssetImage("assets/images/doctorr.png"),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Doctor',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      // SizedBox(width: 30,),
                      Column(
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            color: Colors.grey,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => AmbulancePage(
                                              hID: widget.logID,
                                            )));
                              },
                              child: Image(
                                image: AssetImage("assets/images/amb.jpg"),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Ambulance',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            color: Colors.grey,
                            child: InkWell(
                              onTap: () {
                                showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: Text('Bookings of ? '),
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
                                                                ViewOnlineBooking(
                                                                    hID: widget
                                                                        .logID)));
                                                  },
                                                  child: Text('Online')),
                                              OutlinedButton(
                                                  onPressed: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                ViewOfflineBooking(
                                                                    hID: widget
                                                                        .logID)));
                                                  },
                                                  child: Text('Offline')),
                                            ],
                                          ),
                                        ),
                                      );
                                    });
                                //Navigator.push(context, MaterialPageRoute(builder: (context)=>BookingPage()));
                              },

                              // onTap: (){
                              //  Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalbookingPage()));
                              // },
                              child: Image(
                                image: AssetImage("assets/images/booking.jpg"),
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Booking',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      //   SizedBox(width: 30,),
                      Column(
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            color: Colors.grey,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => HospitalBloodPage(
                                              hID: widget.logID,
                                            )));
                              },
                              child: Image(
                                image: AssetImage("assets/images/blood.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Blood donation',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
