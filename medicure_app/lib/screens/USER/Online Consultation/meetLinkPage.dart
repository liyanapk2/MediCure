import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/USER/Booking/patientReg.dart';
import 'package:medicure_app/screens/USER/Booking/selectHospital.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/online.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../connect/connect.dart';
import '../../auth/login.dart';
import '../../widgets/custSnackBar.dart';
import '../Blood/blood.dart';
import '../Booking/bookiingHome.dart';
import '../Emergency/done.dart';
import '../Notification/notification.dart';
import '../profile/prfile2.dart';
import '../profile/profileform.dart';

class MeetLinkPage extends StatefulWidget {
  var logID;
  var type;
  var pid;
  var bid;
  MeetLinkPage({Key? key,required this.logID,required this.pid,required this.bid}) : super(key: key);
  @override
  State<MeetLinkPage> createState() => _MeetLinkPageState();
}


class _MeetLinkPageState extends State<MeetLinkPage> {
  String? meet;
  var flag;
  String? componentName;
  var linkctrl=TextEditingController();
  var mylinkcode;
  Future<void> _refresh() async {
    // Call your API or update your data source here
    setState(() {
      getData();
    });
  }
  Future<dynamic> getData() async {
    print(widget.pid);
    var data={
      'logID':widget.pid,
      'bid':widget.bid,
    };
    var response= await post(Uri.parse('${Con.url}/getMeetLink.php'),body: data);
    print(response.body);
    // print(jsonDecode(response.body)['hsptl_name']) ;
    // hospital=jsonDecode(response.body)['hsptl_name'];
    meet=jsonDecode(response.body)['link'];
    int index = meet?.lastIndexOf('/') ?? -1;
    componentName = meet?.substring(index + 1);
    print(componentName);
    mylinkcode=componentName;


    print(meet);
    return jsonDecode(response.body);
  }

  // Future<dynamic> sendData() async {
  //   print(meet.text);
  //   var data={
  //     'pid':regNo.text,
  //     'pass':pass.text,
  //   };
  //   var response= await post(Uri.parse('${Con.url}/patientLogin.php'),body: data);
  //   print(response.body);
  //
  //   if(response.statusCode==200){
  //     if(jsonDecode(response.body)['result']=='success') {
  //       flag = 1;
  //       print('flag value:$flag');
  //       print(widget.logID);
  //
  //       if (flag == 1) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //             snackMsg('Logged In ...'));
  //         print(widget.logID);
  //
  //
  //         Navigator.pushReplacement(context,
  //             MaterialPageRoute(builder: (context) => SelectHospital(
  //
  //               logID: widget.logID,
  //               type: widget.type,
  //               pid: regNo.text,
  //             )));
  //       } else {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //             errorSnackMsg('Enter valid Credentials ! Login Failed...'));
  //         Navigator.pushReplacement(context,
  //             MaterialPageRoute(builder: (context) => MeetLinkPage(
  //                 logID: widget.logID, type: widget.type)));
  //       }
  //     }
  //
  //
  //     else {
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //           errorSnackMsg('Enter valid Credentials !\n Login Failed...'));
  //       Navigator.pushReplacement(context,
  //           MaterialPageRoute(builder: (context) => MeetLinkPage(
  //               logID: widget.logID, type: widget.type)));
  //     }
  //     return jsonDecode(response.body);
  //
  //
  //
  //   }
  //   else{
  //     return Center(child: CircularProgressIndicator());
  //   }  }



  @override
  void initState(){
    super.initState();

    print("Meet Doctor ${widget.logID}");
    //linkctrl.text=mylinkcode;
    setState(() {
      getData();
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
          child:  Center(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                children: [

                  SizedBox(
                    height: 50,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text('Meet Doctor',
                        style: TextStyle(color: Color(0xff5E2626), fontSize: 25, fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text('Tap on the link below to join the meet',
                        style: TextStyle(color: Color(0xff5E2626), fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  SizedBox(
                    height: 30,
                  ), Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text('Your meet code : $componentName',
                        style: TextStyle(color: Color(0xff5E2626), fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                  //   child: Container(
                  //     height: 40,
                  //     width: 200,
                  //     child: TextFormField(
                  //       controller: linkctrl,
                  //       keyboardType: TextInputType.text,
                  //       obscureText: true,
                  //       decoration: InputDecoration(
                  //           border: InputBorder.none,
                  //
                  //          // hintText: 'meet code',
                  //           //  label: Text('Password'),
                  //           filled: true, fillColor: Colors.white),
                  //       // textAlign: TextAlign.center,
                  //      // readOnly: true,
                  //     ),
                  //   ),
                  // ),
                  SizedBox(
                    height: 30,
                  ),
                  ElevatedButton(
                      onPressed: () async {
                        final Uri uri =
                        Uri(scheme: "https", host: 'meet.google.com');
                        if (await launchUrl(uri,
                            mode: LaunchMode.externalApplication)) {
                          throw "can't launch url";
                        }
                      },
                      child: Text("Join the Meet"))//op
                  // Center(
                  //   child: GestureDetector(
                  //     onTap: _launchMeetUrl,
                  //     child: Text(
                  //       'Join Google Meet',
                  //       style: TextStyle(
                  //         fontSize: 24.0,
                  //         color: Colors.blue,
                  //       ),
                  //     ),
                  //   ),
                  // ),


                  // SizedBox(height: 5,),
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                  //   child: Container(
                  //     height: 40,
                  //     width: 200,
                  //     decoration: BoxDecoration(
                  //       //  borderRadius: BorderRadius.circular(20),
                  //       color: Colors.white ,
                  //     ),
                  //   ),
                  // ),
                  ,SizedBox(height: 30,),
                  // ElevatedButton(onPressed: (){}, child: Text('Submit')),

                ],
              ),
            ),
          ),

        ),
      ),
    );
  }
  // _launchMeetUrl() async {
  //   meet="https://meet.google.com";
  //   print(meet);
  //   if (await canLaunchUrl(Uri.parse(meet!))) {
  //    // var link=Uri.parse(meet);
  //     await launchUrl(Uri.parse(meet!) );
  //   } else {
  //     throw 'Could not launch $meet';
  //   }
  // }
}
