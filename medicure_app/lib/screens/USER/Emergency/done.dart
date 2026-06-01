import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/USER/location/location_controller.dart';

import '../../../connect/connect.dart';
import 'emergency1.dart';

class EmergencyPage extends StatefulWidget {
   EmergencyPage({Key? key,required this.logID}) : super(key: key);
 var logID;
  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {

  var msg;
  var loc;
  var myLoc;
  var myLatitude;
  var myLongitude;

  Future<void> _refresh() async {
    // Call your API or update your data source here
    setState(() {
      setState(() {

      });
    });
  }
  Future<void> sendData() async {
    var data={
      "msg":msg,
      "loc":loc,
      "lat":myLatitude.toString(),
      "long":myLongitude.toString(),
      'logID':widget.logID,
      "date":DateTime.now().toString()

    };

    var response=await post(Uri.parse('${Con.url}sendEmergency.php'),body: data);
    print(response.body);
    print(response.statusCode);
    if(jsonDecode(response.body)['result']=='Success'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Request Send to all Hospitals..')));
      Navigator.push(context, MaterialPageRoute(builder: (context)=>DonePage()));
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);


    }
    else
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to Register..')));

  }

  // var mapLocation=TextEditingController();
  @override
  void initState(){
super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationController>(
      init:LocationController(),
      builder:(controller){

          controller.getCurrentLocation();
          // mapLocation.text= controller.currentLocation == null ? '--No Location Selected--' :
          // controller.currentLocation!;
          // mapLocation.text= controller.currentLocation == null ? '--Wait a while to get Location--' :
          // controller.currentLocation!;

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
                          ]),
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
                                borderRadius:
                                    BorderRadius.only(bottomRight: Radius.circular(70))),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10, top: 15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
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
                                      //   MaterialPageRoute(
                                      //       builder: (context) => UserHomePage()),
                                      // );
                                    },
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Text(
                                    'Emergency',
                                    style: TextStyle(
                                        color: Color(0xff000000),
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
        // SizedBox(height: 21,),
        // Text('Your Location',
        //     style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
        // SizedBox(height: 28,),

                          Container(
                            height: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Color(0xffC3C3E3),
                            ),

                            child: ListTile(
                              leading: Container(
                                  child: Icon(
                                    Icons.location_on,
                                    size: 30,
                                  )) ,
                              title:Text(
                                'My Location',
                                style: TextStyle(
                                    fontSize: 19, fontWeight: FontWeight.bold),
                              ),
                              subtitle: (controller.currentLocation == null) ? Text('--Wait a while to get Location--' ):
                              Text(controller.currentLocation!),
                              // trailing:  TextButton(
                              //     onPressed: () {}, child: Text('Change')),
                            ),
                          ),


        //                   Container(
        // // width: 397,
        //                     height: 150,
        //                     decoration: BoxDecoration(
        //                       borderRadius: BorderRadius.circular(20),
        //                       color: Color(0xffC3C3E3),
        //                     ),
        //
        //                     child: Row(
        //                       mainAxisAlignment: MainAxisAlignment.center,
        //                       crossAxisAlignment: CrossAxisAlignment.center,
        //                       children: [
        //                         Container(
        //                             child: Icon(
        //                           Icons.location_on,
        //                           size: 30,
        //                         )),
        //                         Expanded(
        //                           child: Container(
        //                             height: 150,
        //                             width: 100,
        //                             child: Column(
        //                               children: [
        //                                 SizedBox(
        //                                   height: 5,
        //                                 ),
        //                                 Padding(
        //                                   padding: const EdgeInsets.only(right: 30),
        //                                   child: Text(
        //                                     'My Location',
        //                                     style: TextStyle(
        //                                         fontSize: 19, fontWeight: FontWeight.bold),
        //                                   ),
        //                                 ),
        //                                 SizedBox(
        //                                   height: 10,
        //                                 ),
        //                                 Padding(
        //                                   padding: const EdgeInsets.symmetric(horizontal: 16.0),
        //                                   child:
        //                                   (controller.currentLocation == null) ? Text('--Wait a while to get Location--' ):
        //                                   Text(controller.currentLocation!),
        //                                  ),
        //                                   // Padding(
        //                                 //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
        //                                 //   child: TextFormField(
        //                                 //     controller:mapLocation,
        //                                 //     decoration: InputDecoration(
        //                                 //       border:InputBorder.none,
        //                                 //       // label: Text('--No Location Selected--'),
        //                                 //     ),
        //                                 //     textAlign: TextAlign.center,
        //                                 //   ),
        //                                 // ),
        //                                 // Padding(
        //                                 //   padding: const EdgeInsets.only(left: 20),
        //                                 //   child:
        //                                 //       Text('lorem ipsum lorem ipsum lorem ipsum'),
        //                                 // ),
        //                                 // Padding(
        //                                 //   padding: const EdgeInsets.only(left: 10),
        //                                 //   child: Text('lorem ipsum lorem ipsum'),
        //                                 // )
        //                               ],
        //                             ),
        //                           ),
        //                         ),
        //                         Expanded(
        //                           child: Align(
        //                               alignment: Alignment.bottomRight,
        //                               child: TextButton(
        //                                   onPressed: () {}, child: Text('Change'))),
        //                         )
        //                       ],
        //                     ),
        //                   ),
                          SizedBox(
                            height: 85,
                          ),
                          Text('Click below to Send Notification to Hospitals',style: TextStyle(color: Colors.red,fontSize: 18),),

                          SizedBox(
                            height: 85,
                          ),

                          InkWell(
                            onTap: () {
                              print(controller.currentLocation!);
                              loc=controller.currentLocation!;
                              myLoc=controller.myPlace!;
                              myLatitude=controller.myLat;
                              myLongitude=controller.myLong;
                              print(myLatitude);
                              print(myLongitude);
                              msg='Need Help !! Met with an Accident ';
                              _dialogBuilder(context);
                            },
                            child: Container(
                              height: 61,
                              width: 328,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xffC3C3E3),
                              ),
                              child: Center(child: Text('ACCIDENT')),
                            ),
                          ),
                          SizedBox(
                            height: 50,
                          ),
                          InkWell(
                            onTap: () {
                              loc=controller.currentLocation!;
                              myLatitude=controller.myLat;
                              myLongitude=controller.myLong;
                              print(myLatitude);
                              print(myLongitude);
                              msg='Need Help for a  Paralyse Case';
                              _dialogBuilder(context);
                            },
                            child: Container(
                              height: 61,
                              width: 328,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xffC3C3E3),
                              ),
        // padding: EdgeInsets.only(bottom: 45, right: 37),
                              child: Center(child: Text('PARALYZED')),
                            ),
                          ),
                          SizedBox(
                            height: 100,
                          ),
        //                   Container(
        // // color: Colors.white,
        //                     child: Padding(
        //                       padding: const EdgeInsets.only(bottom: 0),
        //                       child: TextFormField(
        //                         cursorColor: Colors.white,
        //                         decoration: const InputDecoration(
        //                           // icon: const Icon(Icons.),
        //
        //                           labelText: 'Other',
        //                         ),
        //                       ),
        //                     ),
        //                   ),
        //                   SizedBox(
        //                     height: 20,
        //                   ),
        //                   Align(
        //                     alignment: AlignmentDirectional.bottomEnd,
        //
        //                     child: Center(
        //                       child: OutlinedButton(
        //                         onPressed: () {
        //                           _dialogBuilder(context);
        //                         },
        //                         child: const Text('Submit'),
        //                       ),
        //                     ),
        // // SizedBox(height: 61,),
        // // Container(
        // //   height:346 ,
        // // child: ListView.builder(
        // //   itemCount: 2,
        // //     itemBuilder: ( index,Context),
        // //
        // // return padding:(
        // // padding: const EdgeInsects.only(left: 51, right:51),
        // //  ),
        // // }
        // // ],
        // //           ),
        // //           // ),
        //                   ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
      }
    );
  }

  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
//  title: const Text('Basic dialog title'),
          content: Container(
            height: 100,
            child: Column(children: const [
              Icon(Icons.notifications),
              Text('Are you sure you want send Emergency Notification.'),
            ]),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () {
                sendData();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DonePage()),
                );
// Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
