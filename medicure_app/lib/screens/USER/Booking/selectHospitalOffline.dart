import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/Booking/selectDoctor.dart';
import 'package:medicure_app/screens/USER/Booking/selectDoctorOffline.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Blood/blood2.dart';
import 'package:http/http.dart';

import '../../widgets/custLottie.dart';

class SelectHospitalOffline extends StatefulWidget {
  SelectHospitalOffline({Key? key, required this.logID, required this.type,required this.pid})
      : super(key: key);
  var logID, type,pid;
  @override
  State<SelectHospitalOffline> createState() => _SelectHospitalOfflineState();
}

class _SelectHospitalOfflineState extends State<SelectHospitalOffline> {
  var flag = 0;
  Future<dynamic> getData() async {
    var response = await get(Uri.parse('${Con.url}/offlineHospitalList.php'));

    print(response.body);
    jsonDecode(response.body)[0]['result'] == 'success' ? flag = 1 : flag = 0;
    return jsonDecode(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      width: 430,
                      height: 137,
                      decoration: const BoxDecoration(
                          color: Color(0xffC8C8D3),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(
                        top: 25,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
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
                                  //   MaterialPageRoute(builder: (context) => UserHomePage()),
                                  // );
                                },
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Which Hospital are you looking for ?',
                              style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      )),
                  SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                  ),
                  SingleChildScrollView(
                    child: Container(
                      height: 700,
                      child: FutureBuilder(
                          future: getData(),
                          builder: (context, snapshot) {
                            if (snapshot.hasError)
                              print('Error:${snapshot.error}');
                            print('Inside doctor list: ${snapshot.hasData}');
                            if (!snapshot.hasData) {
                              return const Center(
                                child: Text('No Data..'),
                              );
                            }
                            return flag == 0
                                ? lottieNothing()
                                :  ListView.builder(
                              itemCount: snapshot.data.length,
                              itemBuilder: (context,index){
                                return Padding(
                                    padding: const EdgeInsets.only(bottom: 8.0, left: 15, right: 15),
                                    child: Container(
                                        height: 100,
                                        color: Colors.white,
                                        child: ListTile(
                                          onTap: (){
                                            Navigator.push(context, MaterialPageRoute(builder: (context)=>SelectDoctorOffline(
                                                logID: widget.logID,
                                                type: widget.type,
                                                hID: snapshot.data[index]['id'],
                                                pid:widget.pid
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
                                            child:Image(image: AssetImage('assets/images/Hospital.jpg'),fit: BoxFit.cover,) ,
                                          ),
                                          title:Text(snapshot.data![index]['hsptl_name'],),
                                          subtitle:  Text(snapshot.data![index]['place']) ,
                                        )
                                    ));

                              },

                            );
                          }),
                    ),
                  ),
                ],
              ),
            )));
  }
}
