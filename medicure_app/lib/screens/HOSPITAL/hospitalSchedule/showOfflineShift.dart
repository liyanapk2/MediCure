import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

import '../../../connect/connect.dart';
class ShowOfflineShift extends StatefulWidget {
  const ShowOfflineShift({Key? key}) : super(key: key);

  @override
  State<ShowOfflineShift> createState() => _ShowOfflineShiftState();
}

class _ShowOfflineShiftState extends State<ShowOfflineShift> {
  Future<dynamic> getData() async {
    // var data={
    //   'hosptl_id':widget.hID,
    // };
    var response = await get(Uri.parse('${Con.url}/viewOfflineShift.php'));
    print(response.body);

    if(response.statusCode==200){
      if(jsonDecode(response.body)[0]['result']=='success'){

        return jsonDecode(response.body);
      }else
        Center(child: Text('Nothing to show'),);

    }


    else
      throw Exception('Unable to load Data');


  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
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
                      width: 430,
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
                                icon: Icon(Icons.arrow_back_rounded, size: 30, color: Colors.white,),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                                  // );
                                },
                              ),
                              SizedBox(width: 180,),

                            ],
                          ),
                          SizedBox(height: 10,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              'Offline Shifts',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.all(15.0),
                  //   child: TextFormField(
                  //     decoration:const InputDecoration(
                  //         hintText: 'Search Doctor',
                  //         filled: true, fillColor: Colors.white,
                  //         suffixIcon: Icon(Icons.search),
                  //         border: OutlineInputBorder(
                  //             borderSide: BorderSide()
                  //
                  //         )
                  //     ),
                  //   ),
                  // ),
                  SizedBox(height: 10,),
                  // Padding(
                  //   padding: const EdgeInsets.only (left: 8.0),
                  //   child: const Text(
                  //     'Doctors',
                  //     style: TextStyle(color: Color(0xffEEE9F2), fontSize: 24, fontWeight: FontWeight.bold),
                  //   ),
                  // ),
                  Container(
                    height:700 ,
                    child: FutureBuilder(
                        future: getData(),
                        builder: (context,snapshot) {
                          if (snapshot.hasData) {
                            return ListView.builder(
                              itemCount: snapshot.data.length,
                              itemBuilder: (context,index){

                                return Padding(
                                  padding: const EdgeInsets.only(top:10,bottom: 20.0),
                                  child: InkWell(
                                    onTap: (){


                                    },
                                    child: Container(
                                      width: 390,
                                      height: 90,
                                      // color: Colors.white,
                                      // padding: EdgeInsets.only(left:8),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          // Container(
                                          //   height: 90,
                                          //   width: 96,
                                          //   color: Colors.grey,
                                          //   child: Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
                                          //     fit: BoxFit.cover,
                                          //   ),
                                          // ),
                                          Text('Shift ${index+1} ',
                                            style: TextStyle(color: Color(
                                                0xffffffff), fontSize: 25, fontWeight: FontWeight.bold),),
                                          SizedBox(height: 10,),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text(snapshot.data![index]['time1'],
                                                style: TextStyle(color: Color(
                                                    0xffffffff), fontSize: 20, fontWeight: FontWeight.bold),),
                                              Text(' to ',
                                                style: TextStyle(color: Color(
                                                    0xffffffff), fontSize: 20, fontWeight: FontWeight.bold),),

                                              Text(snapshot.data![index]['time2'],
                                                style: TextStyle(color: Color(
                                                    0xffffffff), fontSize: 20, fontWeight: FontWeight.bold),),
                                            ],
                                          ),
                                          SizedBox(height: 20,),


                                        ],

                                      ),
                                    ),
                                  ),
                                );
                              },

                            );
                          }
                          else{
                            return Center(child: Text('No Shifts Found...'));
                          };
                        }

                    ),
                  ),
                ],
              ),
            )
        ),
      ),
    );
  }
}
