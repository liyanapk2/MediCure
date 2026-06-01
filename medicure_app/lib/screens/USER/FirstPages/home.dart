import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/USER/Booking/acceptedOnlineBookings.dart';
import 'package:medicure_app/screens/USER/Booking/bookNow.dart';
import 'package:medicure_app/screens/USER/FirstPages/userNotification.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/online.dart';

import '../../../connect/connect.dart';
import '../../auth/login.dart';
import '../Blood/blood.dart';
import '../Booking/bookiingHome.dart';
import '../Emergency/done.dart';
import '../Notification/notification.dart';
import '../profile/prfile2.dart';
import '../profile/profileform.dart';

class UserHomePage extends StatefulWidget {
  var logID;
  UserHomePage({Key? key,required this.logID}) : super(key: key);
  @override
  State<UserHomePage> createState() => _UserHomePageState();
}


class _UserHomePageState extends State<UserHomePage> {
  var choice;
  var userID;
  // List<String> popups = [
  //   'My Booking',
  //   'History',
  //   'First aid',
  //   'Help',
  //   'Logout'
  // ];

    Future<dynamic> getData() async {
      var data={
        'userloginID':userID.toString()
      };
      var response= await post(Uri.parse('${Con.url}/getProfileData.php'),body: data);
      print(response.body);

      return jsonDecode(response.body);
    }



  @override
  void initState(){
    super.initState();
    userID=widget.logID;
    print("Inside userHome ${userID}");
    getData();
    setState(() {

    });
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
                  Color(0xff8cabde),
                  Color(0xff113f8a),
                  Color(0xff031b41),
                ],
              ),
            ),
            child: Stack(
              children: [
                Container(
                  width: 430,
                  height: 137,
                  decoration: const BoxDecoration(
                      color: Color(0xffC8C8D3),
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(70))),
                  padding: EdgeInsets.only(top: 30, right: 0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              child: Text(
                                'MediCure',
                                style: TextStyle(color: Color(0xff000000), fontSize: 32, fontWeight: FontWeight.bold),),
                            ),
                            SizedBox(width: 60),
                            IconButton(
                               icon: Icon(Icons.notifications, size: 30,),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => UserNotification(logID: widget.logID)),
                                );
                              },
                            ),
                            SizedBox(width: 80,),
                            PopupMenuButton(
                              onSelected: (String value) {
                                switch (value) {

                                  case 'logout':
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => LoginPage()),
                                    );  break;
                                  default:
                                    break;
                                }
                              },
                              // icon: Icon(Icons.more_vert_sharp, color: Colors.white,size: 40,),
                              iconSize:30,
                              // onSelected: (value) {
                              //   //print the selected option
                              //   print(value);

                              //Update the current choice.
                              //However, this choice won't be updated in body section since it's a Stateless widget.
                              // choice = value.toString();
                              //},
                              itemBuilder: (BuildContext context) {
                                return [
                                  // PopupMenuItem(
                                  //   value:'schedule',
                                  //   child: Text('Schedule'),
                                  //   onTap: (){
                                  //     print('schedule pressed');
                                  //
                                  //
                                  //   },),
                                  PopupMenuItem(
                                      onTap: (){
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
                                      value:'logout',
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
                SizedBox(height: 20,),

                SizedBox(height: 90,),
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
                          color:  Color(0xff000000),
                        ),
                        child: ListView.builder(

                          itemCount: snapshot.data.length,

                          itemBuilder: (context,index){
                            List list=snapshot.data;
                            return  Padding(
                              padding: const EdgeInsets.only(left: 15, top: 8),
                              child: ListTile(
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Profile1Page(

                                    email:list[index]['email'] ,
                                    name:list[index]['name'] ,
                                    place:list[index]['place'] ,
                                    phone:list[index]['phone'] ,
                                    dob:list[index]['dob'] ,
                                    gender:list[index]['gender'] ,
                                    bloodgp:list[index]['bloodgp'] ,
                                    userloginID:userID ,
                                  )));
setState(() {

});
                                },

                                leading:   Icon(Icons.person_pin, size: 40, color: Colors.white,),

                                title:   Text(list[index]['name'], style: TextStyle(color: Color(0xffFFFFFF), fontSize: 18, fontWeight: FontWeight.bold),),

                                subtitle:   Text(list[index]['place'], style: TextStyle(color: Color(0xffFFFFFF), fontSize: 12, ),),


                              ),
                            );
                          },

                        ),

                        ),
                      );
                  }
                ),


                 Padding(
                   padding: const EdgeInsets.only(top: 310, left: 20),
                   child: GridView(
                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                       crossAxisCount: 2,
                       mainAxisSpacing: 8,
                       crossAxisSpacing: 5,
                       childAspectRatio:1
                     ),
                     children: [
                       Container(
                         height:100,
                         width: 100,
                         child: Column(
                           mainAxisAlignment: MainAxisAlignment.center,
                           crossAxisAlignment: CrossAxisAlignment.center,
                           children: [
                             ClipOval(
                               child: Container(
                                 height: 60,
                                 width: 60,
                                 color: Colors.grey,
                                 child: InkWell(
                                   onTap: (){
                                     Navigator.push(context, MaterialPageRoute(builder: (context)=>EmergencyPage(
                                       logID: widget.logID,
                                     )));
                                   },
                                   child: Image(image: AssetImage("assets/images/emergency.jpg"),
                                   fit: BoxFit.cover,),
                                 ),
                               ),
                             ),
                             SizedBox(height: 15,),
                             Text('Emergency',
                               style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                           ],
                         ),
                       ),
                      // SizedBox(width: 40,),
                       Container(
                         height: 100,
                         width: 100,
                         child: Column(
                           mainAxisAlignment: MainAxisAlignment.center,
                           crossAxisAlignment: CrossAxisAlignment.center,

                           children: [
                              ClipOval(
                                child: Container(
                                 height: 60,
                                 width: 60,
                                 color: Colors.grey,
                                 child: InkWell(
                                   onTap: (){
                                     showDialog(
                                         context: context,
                                         builder: (context){
                                           return AlertDialog(
                                             title: Text('Booking for ? '),
                                             content: Container(
                                               height: 150,
                                               child: Column(
                                                 mainAxisAlignment: MainAxisAlignment.center,
                                                 crossAxisAlignment: CrossAxisAlignment.center,
                                                 children: [
                                                   OutlinedButton(onPressed: (){

                                             Navigator.push(context, MaterialPageRoute(builder: (context)=>BookNowPage(logID: widget.logID,type:'Online')));

                                             }, child: Text('Online')),
                                                   OutlinedButton(onPressed: (){

                                             Navigator.push(context, MaterialPageRoute(builder: (context)=>BookNowPage(logID: widget.logID,type:'Offline')));

                                             }, child: Text('Offline')),



                                                 ],
                                               ),
                                             ),
                                           );
                                         }
                                     );
                                     //Navigator.push(context, MaterialPageRoute(builder: (context)=>BookingPage()));
                                   },
                                   child: Image(image: AssetImage("assets/images/booking.jpg"),
                                   fit: BoxFit.cover,),
                                 ),
                             ),
                              ),
                             SizedBox(height: 15,),

                             Text('Booking',
                               style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                           ],
                         ),
                       ),
                       Container(
                         height: 100,
                         width: 100,
                         child: Column(
                           mainAxisAlignment: MainAxisAlignment.center,
                           crossAxisAlignment: CrossAxisAlignment.center,

                           children: [
                              ClipOval(
                                child: Container(
                                  height: 60,
                                 width: 60,
                                 color: Colors.grey,
                                 child: InkWell(
                                   onTap: (){
                                     Navigator.push(context, MaterialPageRoute(builder: (context)=>AcceptedOnlineBookings(
                                       logID: widget.logID,
                                     )));
                                   },
                                   child: Image(image: AssetImage("assets/images/online.webp"),
                                     fit: BoxFit.cover,),
                                 ),
                             ),
                              ),
                             SizedBox(height: 15,),

                             Text('Online consultation',
                               style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                           ],
                         ),
                       ),
                       // SizedBox(width: 30,),
                       Container(
                         height: 100,
                         width: 100,
                         child: Column(
                           mainAxisAlignment: MainAxisAlignment.center,
                           crossAxisAlignment: CrossAxisAlignment.center,

                           children: [
                             ClipOval(
                               child: Container(
                                 height: 60,
                                 width: 60,
                                 color: Colors.grey,
                                 child: InkWell(
                                   onTap: (){
                                     Navigator.push(context, MaterialPageRoute(builder: (context)=>BloodPage()));
                                   },
                                   child: Image(image: AssetImage("assets/images/blood.png"),
                                     fit: BoxFit.cover,),
                                 ),
                               ),
                             ),
                             SizedBox(height: 15,),

                             Text('Blood donation',
                               style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                           ],
                         ),
                       ),

                     ],
                   ),

                 ),







              ],
            )

        ),
      ),
    );
  }
}
