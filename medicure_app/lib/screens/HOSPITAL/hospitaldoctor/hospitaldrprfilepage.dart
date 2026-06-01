import 'package:flutter/material.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctor1.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfl.dart';


class HospitalDRprofilePage extends StatefulWidget {
  const HospitalDRprofilePage({Key? key}) : super(key: key);

  @override
  State<HospitalDRprofilePage> createState() => _HospitalDRprofilePageState();
}

class _HospitalDRprofilePageState extends State<HospitalDRprofilePage> {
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back_rounded, size: 40,color: Colors.white,),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(builder: (context) => HospitalDoctordetailPage()),
                                  // );
                                },
                              ),
                              // SizedBox(width: 310,),
                              Icon(Icons.notifications, size: 40, color: Colors.white,),
                            ],
                          ),
                          SizedBox(height: 30,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              'Doctor Profile',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),
                  SizedBox(height: 10,),

                  Padding(
                    padding: const EdgeInsets.only(left: 30, top: 50),
                    child: Container(
                      width: 350,
                      height: 400,
                      color: Color(0xffEEE9F2),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15, top: 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 80),
                                  child: Icon(Icons.person_pin, size: 150,),
                                ),
                                SizedBox(width: 50,),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 80),
                                  child:IconButton(
                                    icon: Icon(Icons.edit, size: 30),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => doctorprofile()),
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                            SizedBox(height: 10,),
                            Text('Name              :   Rasheed',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 10,),
                            Text('Qualification  :  MBBS,MD',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 10,),
                            Text('Department   :  Cardiology',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 10,),
                            Text('shift                 :  Day',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 10,),

                            SizedBox(height: 10,),

                          ],
                        ),
                      ),
                    ),
                  ),






                ],
              ),
            )
        )
    );
  }
}


