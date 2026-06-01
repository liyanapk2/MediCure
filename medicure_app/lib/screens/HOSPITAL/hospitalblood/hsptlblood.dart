import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hospitalcampaign.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:http/http.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/custLottie.dart';



class HospitalBloodPage extends StatefulWidget {
   HospitalBloodPage({Key? key,required this.hID}) : super(key: key);
  var hID;
  @override
  State<HospitalBloodPage> createState() => _HospitalBloodPageState();
}

class _HospitalBloodPageState extends State<HospitalBloodPage> {
  var flag=0;
  Future<dynamic> getData() async {
    var data={
      'hosptl_id':widget.hID,
    };
    print(widget.hID);

    var response= await post(Uri.parse('${Con.url}/donationList.php'),body:data);

    print(response.body);
    if(response.statusCode==200){
      if(jsonDecode(response.body)[0]['result']=='success'){
        flag=1;
        return jsonDecode(response.body);
      }else {
        flag = 0;
        Center(child: Text('Nothing to show'),);
      }
    }


    else
      throw Exception('Unable to load Data');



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
                        width: 500,
                        height: 137,
                        decoration: const BoxDecoration(
                            color: Color(0xff735353),
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(70))),
                        padding: EdgeInsets.only(top: 25),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.arrow_back_rounded, size: 40,color: Colors.white,),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                                    // );
                                  },
                                ),

                              ],
                            ),
                            SizedBox(height: 20,),
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Text(
                                'Blood Donation',
                                style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                            )
                          ],
                        )
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            width: 205,
                            height: 60,
                            decoration: BoxDecoration(
                                color: Color(0xff5A5570)
                            ),
                            padding: EdgeInsets.only(left: 44, top: 10),
                            child: Text('Donors',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 32, fontWeight: FontWeight.bold),),
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            //Navigator.pop(context);
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalCampaignPage(hID: widget.hID,)));
                          },
                          child: Container(
                             width: 205,
                            height: 60,
                            decoration: BoxDecoration(
                                color: Color(0xffFFFFFF)
                            ),
                            padding: EdgeInsets.only(left: 31, top: 10),
                            child: Text('Campaign',
                              style: TextStyle(color: Color(0xff000000), fontSize: 32, fontWeight: FontWeight.bold),),
                          ),
                        ),
                      ],
                    ),


                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.only (left: 8.0),
                    ),
                    Container(
                      height:700 ,
                  //    color: Colors.white,
                      child: FutureBuilder(
                      future: getData(),
                      builder: (context,snapshot){
    if(snapshot.hasError)print('Error:${snapshot.error}');
    print('Inside doctor list: ${snapshot.hasData}');
    // if(!snapshot.hasData)  {
    // return const Center(child: Text('No Data..'),);
    //
    // }
    return flag==0?lottieNothing():




     ListView.builder(
                        itemCount: snapshot.data.length,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.only( bottom: 8),
                            child: Container(
                              color: Colors.white,
                              child: ListTile(
                                onTap: (){
                                  showDialog(context: context, builder: (context){
                                    return AlertDialog(
                                      icon: Icon(Icons.phone,color: Colors.blue,),
                                      content: Text('Make a Call'),
                                      actions: [
                                        TextButton(onPressed: (){
                                          Uri launchUri = Uri(scheme: 'tel', path: snapshot.data![index]['phone']);
                                          launchUrl(launchUri);


                                        }, child: Text('sure')),
                                        TextButton(onPressed: (){
                                          Navigator.pop(context);
                                        }, child: Text('cancel'))
                                      ],
                                    );
                                  });
                                },
                                tileColor:Colors.red,
                                title:Text(snapshot.data![index]['bgrp'],
                                  style: TextStyle(color: Color(0xff000000), fontSize: 24, fontWeight: FontWeight.bold),),
                                  subtitle: Container(
                                    height: 70,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 0,),
                                        Text(snapshot.data![index]['uname'],
                                          style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                        Text(snapshot.data![index]['place'],
                                          style: TextStyle(color: Color(0xff000000), fontSize: 20,),),

                                      ],
                                    ),
                                  ),
                                trailing: Icon(Icons.phone, size: 30,color: Colors.black,),
                              ),
                            ),
                          );
                        },

                      );


                      }


                      ),
                    )],
                ),
              )
          )
      ),
    );
  }
}


