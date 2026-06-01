import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctor1.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldradd.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfl.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:http/http.dart';

import '../../widgets/custLottie.dart';
import 'hospitalDept.dart';


class HospitalDoctorListPage extends StatefulWidget {
  var hID;
   HospitalDoctorListPage({Key? key,required this.hID}) : super(key: key);

  @override
  State<HospitalDoctorListPage> createState() => _HospitalDoctorListPageState();
}


class _HospitalDoctorListPageState extends State<HospitalDoctorListPage> {
var flag=0;
  var hosptl_id=2;
  Future<dynamic> getDoctors() async {
    var data={
      'hosptl_id':widget.hID
    };
    var response = await post(Uri.parse('${Con.url}/Drlist.php'),body: data);
    print(response.body);

      jsonDecode(response.body)[0]['result']=='success'
          ?flag=1
          :flag=0;
        return jsonDecode(response.body);


  }
  Future<dynamic> getDept() async {
    var data={
      'hosptl_id':widget.hID
    };
    var response = await post(Uri.parse('${Con.url}/dept.php'),body: data);
    print(response.body);

    if(response.statusCode==200){
      if(jsonDecode(response.body)[0]['result']=='success'){
    //     setState(() {
    //
    // flag=1;
    //     });
flag=1;
        return jsonDecode(response.body);
      }else
       flag=0;

    }


    else
      throw Exception('Unable to load Data');


  }
@override
void initState(){
    super.initState();

    getDept();
    getDoctors();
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
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                                    // );
                                  },
                                ),
                                SizedBox(width: 200,),
                                OutlinedButton(onPressed: (){

                                  Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (context) => HospitalDepartmentList(
                                              hID: widget.hID,
                                            )),
                                          );
                                }, child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,

                                  children: [
                                    Icon(Icons.add),
                                    Text('Doctors'),
                                  ],
                                )),


                                // IconButton(
                                //   icon: Icon(Icons.add, size: 35, color: Colors.white,),
                                //   onPressed: () {
                                //     Navigator.push(
                                //       context,
                                //       MaterialPageRoute(builder: (context) => HospitalDepartmentList(
                                //         hID: widget.hID,
                                //       )),
                                //     );
                                //
                                //   },
                                // ),

                              ],
                            ),
                            SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                'Doctors',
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
                        future: getDoctors(),
                       builder: (context,snapshot) {
                         if(snapshot.hasError)print('Error:${snapshot.error}');
                         print('Inside doctor list: ${snapshot.hasData}');
                         if(!snapshot.hasData)  {
                           return const Center(child: Text('No Data..'),);

                         }
                         return flag==0?lottieNothing():
                         ListView.builder(
                           itemCount: snapshot.data.length,
                           itemBuilder: (context,index){
                             return Padding(
                               padding: const EdgeInsets.only(bottom: 8.0),
                               child:
                               InkWell(
                                 // onTap: (){
                                 //   Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalDoctordetailPage(
                                 //     name: snapshot.data[index]['drname'],
                                 //     quali: snapshot.data[index]['qual'],
                                 //     spcl: snapshot.data[index]['deptName'],
                                 //
                                 //     phone: snapshot.data[index]['phn_no'],
                                 //     dID: snapshot.data[index]['docLogID'],
                                 //     hID: widget.hID
                                 //
                                 //   )));
                                 // },
                                 child: Container(
                                        height: 100,
                                     color: Colors.white,
                                   //  padding: EdgeInsets.only(left: 50),
                                     child: Row(
                                        children: [
                                          ConstrainedBox(
                                            constraints: BoxConstraints(
                                              minWidth: 80,
                                              minHeight: 260,
                                              maxWidth: 100,
                                              maxHeight: 264,
                                            ), child: Image.asset('assets/images/doctors/doc4.jpg', fit: BoxFit.fill),
                                          ),
                                          SizedBox(width: 10,),
                                          Container(
                                            height: 280,
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(height: 10,),
                                                Text(snapshot.data![index]['drname'],
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                                SizedBox(height: 10,),
                                                Text(snapshot.data![index]['deptName'],
                                                  style: TextStyle(color: Color(0xff000000), fontSize: 16,),),
                                              ],
                                            ),
                                          ),

                                        ],

                                     )


                                 ),
                               ),
                             );
                           },

                         );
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


