import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfilepage.dart';

class  doctorprofile extends StatefulWidget {
  const doctorprofile({Key? key}) : super(key: key);

  @override
  State<doctorprofile> createState() => _doctorprofileState();
}

class _doctorprofileState extends State<doctorprofile> {
  String?gender;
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
              children: [
                Container(
                  width: 430,
                  height: 137,
                  decoration: const BoxDecoration(
                      color: Color(0xff735353),
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(70))),
                  padding: EdgeInsets.only(top: 20, left: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.arrow_back_sharp, size: 40,color: Color(0xffFFFFFF),),
                          SizedBox(width: 300,),
                          Icon(Icons.notifications,size: 40,color: Color(0xffFFFFFF),),
                        ],
                      ),
                      SizedBox(height: 30,),
                      Text(
                        'Doctor Profile',
                        style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),)

                    ],
                  ),

                ),
                SizedBox(height: 28,),
                Container(
                  width: 390,
                  height: MediaQuery.of(context).size.height*2,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xffEEE9F2),
                  ),
                  padding: EdgeInsets.only( right: 20, left: 20, top: 15
                  ),

                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Column(
                          children: [
                            Icon(CupertinoIcons.profile_circled, size: 150,),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                style: TextStyle(height: 0.2,),
                                keyboardType: TextInputType.name,
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    // hintText: 'Enter your name',
                                    label: Text('Name '),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),


                        SizedBox(height: 10,),

                        Row(
                          children: [

                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.text,
                                style: TextStyle(height: 0.2,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('Qualification '),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Expanded(
                                child: TextFormField(
                                    keyboardType: TextInputType.text,
                                    style:
                                    TextStyle(height: 0.2,),
                                    decoration: InputDecoration(
                                        filled: true,fillColor: Colors.white,
                                        label: Text('Department '),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),
                                        )
                                    )
                                )
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.text,
                                style: TextStyle(height: 0.2,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('Experience '),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),

                        Row(
                          children: [

                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.text,
                                style: TextStyle(height: 0.2,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('Shift '),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),


                        SizedBox(height: 20,),
                        Padding(
                          padding: const EdgeInsets.only(left: 100),
                          child: Row(
                            children: [
                              Container(
                                width: 130,
                                height: 40,
                                color: Color(0xff611313),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 24, top: 4),
                                  child: InkWell(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalDRprofilePage()));
                                    },
                                    child: Text(
                                      'submit',
                                      style: TextStyle(color: Color(0xffFFFFFF), fontSize: 25, fontWeight: FontWeight.bold),),
                                  ),
                                ),
                              )
                            ],
                          ),

                        )

                        ,
                      ],
                    ),
                  ),
                ),








              ],
            ),
          ),


        ) );
  }
}