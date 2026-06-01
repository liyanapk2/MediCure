import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambprfledit.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambulance2.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/amulancereg.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:http/http.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/custLottie.dart';


class AmbulancePage extends StatefulWidget {
  var hID;
   AmbulancePage({Key? key,required this.hID}) : super(key: key);

  @override
  State<AmbulancePage> createState() => _AmbulancePageState();
}

class _AmbulancePageState extends State<AmbulancePage> {
  var flag;
  Future<dynamic> getData() async {
    var data={
      'hosptl_id':widget.hID.toString()
    };
    var response= await post(Uri.parse('${Con.url}/ambList.php'),body: data);
    print(response.body);
    jsonDecode(response.body)[0]['result']=='success'
        ?flag=1
    :flag=0;
    return jsonDecode(response.body);
  }
  @override
  void initState(){
    super.initState();
    getData();
    print(widget.hID);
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
                    Color(0xffb08787),
                    Color(0xff65403f),
                    Color(0xff3f1a19),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        width: MediaQuery.of(context).size.width,
                        height: 137,
                        decoration: const BoxDecoration(
                            color: Color(0xff735353),
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(70))),
                        padding: EdgeInsets.only(top: 25, right: 0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.arrow_back_rounded, size: 40, color: Colors.white,),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                                    // );
                                  },
                                ),
                                SizedBox(width: 250,),
                                IconButton(
                                  icon: Icon(Icons.add, size: 40, color: Colors.white,),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => AmbulanceRegisterPage(
                                        hID: widget.hID,
                                      )),
                                    );
                                  },
                                ),
                              ],
                            ),
                            SizedBox(height: 15,),
                            Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: Text(
                                'Ambulance HelpLine',
                                style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                            )
                          ],
                        )
                    ),
                    SizedBox(height: 10,),
                    // Padding(
                    //   padding: const EdgeInsets.only (left: 8.0),
                    //   child: Row(
                    //     children: [
                    //       const Text(
                    //         'Ambulance HelpLine',
                    //         style: TextStyle(color: Color(0xffEEE9F2), fontSize: 28, fontWeight: FontWeight.bold),
                    //       ),
                    //       SizedBox(width: 200,),
                    //       Container(
                    //         height: 40,
                    //         width: 40,
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(20),
                    //           color:  Color(0xffFFFFFF),
                    //         ),
                    //         child: IconButton(
                    //           icon: Icon(Icons.edit, size: 30,),
                    //           onPressed: () {
                    //             Navigator.push(
                    //               context,
                    //               MaterialPageRoute(builder: (context) => AmbulanceEditPage(
                    //                 hID: widget.hID,
                    //               )),
                    //             );
                    //           },
                    //         ),
                    //       )
                    //       // SizedBox(width: 150,),
                    //       // Icon(Icons.mode_edit, size: 35,)
                    //     ],
                    //   ),
                    // ),
                    SingleChildScrollView(
                      child: Container(
                        height:700 ,

                          child: FutureBuilder(
                        future: getData(),
                         builder: (context,snapshot) {
                          if(snapshot.hasError)print('Error:${snapshot.error}');
                          print('Inside ambulance list: ${snapshot.hasData}');
                          if(!snapshot.hasData)  {
                          return const Center(child: Text('No Data..'),);

                          }

                          return flag==0?lottieNothing():


                           ListView.builder(
                            itemCount: snapshot.data.length,
                            itemBuilder: (context,index){
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0, left: 15, right: 15),
                                child: Container(
                                  height: 100,
                                  color: Colors.white,
                                  child: ListTile(
                                      onTap: (){

                                        Navigator.push(context, MaterialPageRoute(builder: (context)=>AmbulanceProfileEditPage(
                                          name:snapshot.data[index]['name'] ,
                                          age:snapshot.data[index]['age'] ,
                                          place:snapshot.data[index]['place'] ,
                                          phone:snapshot.data[index]['phn_no'] ,
                                          veh_no:snapshot.data[index]['vhcl_no'] ,
                                        )));

                                      },

                                      leading:Container(
                                          height: 100,
                                          width: 100,
                                          decoration: BoxDecoration(
                                           // borderRadius: BorderRadius.circular(50),
                                           // color: Colors.grey,

                                          ),
                                         //  child: snapshot.data[index]['img']==''?Image(image: AssetImage('assets/images/booking.jpg')):Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
                                         // height: 100,width: 100, fit: BoxFit.fill,),
                                          child:Image(image: AssetImage('assets/images/amb.jpg'),fit: BoxFit.cover,) ,
                                        ),
                                    title:Text(snapshot.data![index]['name'],),
                                    subtitle:  Text(snapshot.data![index]['place']) ,
                                    trailing: IconButton(
                              onPressed:(){
                                showDialog(context: context, builder: (context){
                                  return AlertDialog(
                                    icon: Icon(Icons.phone,color: Colors.blue,),
                                    content: Text('Make a Call'),
                                    actions: [
                                      TextButton(onPressed: (){
                                        Uri launchUri = Uri(scheme: 'tel', path: snapshot.data![index]['phn_no']);
                                        launchUrl(launchUri);
                                          Navigator.pop(context);

                                      }, child: Text('sure')),
                                      TextButton(onPressed: (){
                                        Navigator.pop(context);
                                      }, child: Text('cancel'))
                                    ],
                                  );
                                });

                              },
                              icon:Icon(Icons.phone)
                              )
                              //       Container(
                              //                 width: 120,
                              //                 height: 30,
                              //                 color: Color(0xff65403f),
                              //                 child: Center(
                              //                   child: Text('Send Location',
                              //                   style: TextStyle(color: Color(0xffFFFFFF), fontSize: 14),
                              //               ),
                              //
                              //
                              //     ),
                              //
                              //
                              //
                              //
                              //     // child: Container(
                              //     //   width: 390,
                              //     //   height: 90,
                              //     //   color: Colors.white,
                              //     //   // padding: EdgeInsets.only(left:8),
                              //     //   child: Row(
                              //     //     children: [
                              //     //       Padding(
                              //     //         padding: const EdgeInsets.only(left: 5),
                              //     //         child: Container(
                              //     //           height: 90,
                              //     //           width: 96,
                              //     //           color: Colors.grey,
                              //     //           child: Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
                              //     //           fit: BoxFit.cover,),
                              //     //         ),
                              //     //       ),
                              //     //       Expanded(
                              //     //         child: Row(
                              //     //           children: [
                              //     //             Container(
                              //     //               color: Colors.white,
                              //     //               padding: EdgeInsets.only(left: 20),
                              //     //               child: Column(
                              //     //                 mainAxisAlignment: MainAxisAlignment.start,
                              //     //                 crossAxisAlignment: CrossAxisAlignment.start,
                              //     //                 children: [
                              //     //                   SizedBox(height: 0,),
                              //     //                   Padding(
                              //     //                     padding: const EdgeInsets.only(top: 20),
                              //     //                     child: Row(
                              //     //                       children: [
                              //     //                         Text(snapshot.data![index]['name'],
                              //     //                           style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                              //     //                       ],
                              //     //                     ),
                              //     //                   ),
                              //     //
                              //     //                   SizedBox(height: 10,),
                              //     //                   Text('Current location',
                              //     //                     style: TextStyle(color: Color(0xff000000), fontSize: 16,),),
                              //     //                 ],
                              //     //               ),
                              //     //             ),
                              //     //             Padding(
                              //     //               padding: const EdgeInsets.only(top: 40, left: 40),
                              //     //               child: Container(
                              //     //                 width: 100,
                              //     //                 height: 25,
                              //     //                 color: Color(0xff65403f),
                              //     //                 child: Center(
                              //     //                   child: Text('Send Location',
                              //     //                   style: TextStyle(color: Color(0xffFFFFFF), fontSize: 14),
                              //     //               ),
                              //     //                 ),
                              //     //             ))
                              //     //           ],
                              //     //         ),
                              //     //       ),
                              //     //     ],
                              //     //
                              //     //   ),
                              //     // ),
                              //
                              // )),
                                )
                              ));

                            },

                          );


                         }


                        ),
                      ),
                    ),




                  ],
                ),
              )
          )
      ),
    );
  }
}


