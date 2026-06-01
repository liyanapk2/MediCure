import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambprfledit.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfilepage.dart';

class  ambulanceprofile extends StatefulWidget {
  const ambulanceprofile({Key? key}) : super(key: key);

  @override
  State<ambulanceprofile> createState() => _ambulanceprofileState();
}

class _ambulanceprofileState extends State<ambulanceprofile> {
  String?gender;
  var nameCtrlr=TextEditingController();
  var ageCtrlr=TextEditingController();
  var phoneCtrlr=TextEditingController();
  var placeCtrlr=TextEditingController();
  var vehcleCtrlr=TextEditingController();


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
                          // IconButton(
                          //   icon: Icon(Icons.arrow_back_sharp, size: 40,color: Color(0xffFFFFFF),),
                          //   onPressed: () {
                          //     Navigator.push(
                          //       context, MaterialPageRoute(builder: (context) => AmbulanceProfileEditPage(
                          //
                          //     )),
                          //     );
                          //   },
                          // ),
                        ],
                      ),
                      SizedBox(height: 30,),
                      Text(
                        'Ambulance Profile',
                        style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),)

                    ],
                  ),

                ),
                SizedBox(height: 80,),
                Container(
                  width: 390,
                  height: 400,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xffEEE9F2),
                  ),
                  padding: EdgeInsets.only( right: 20, left: 20, top: 15
                  ),

                  child: Column(
                    children: [
                      SizedBox(height: 10,),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: nameCtrlr,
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
                              controller: ageCtrlr,
                              keyboardType: TextInputType.number,
                              style: TextStyle(height: 0.2,),
                              decoration: InputDecoration(
                                  filled: true, fillColor: Colors.white,
                                  label: Text('Age '),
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
                              controller: placeCtrlr,
                              keyboardType: TextInputType.text,
                              style: TextStyle(height: 0.2,),
                              decoration: InputDecoration(
                                  filled: true, fillColor: Colors.white,
                                  label: Text('Place name'),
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
                                controller: phoneCtrlr,
                                  keyboardType: TextInputType.text,
                                  style:
                                  TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true,fillColor: Colors.white,
                                      label: Text('Phone Number '),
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
                              controller: vehcleCtrlr,
                              keyboardType: TextInputType.text,
                              style: TextStyle(height: 0.2,),
                              decoration: InputDecoration(
                                  filled: true, fillColor: Colors.white,
                                  label: Text('Vehicle Number'),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),

                                  )
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),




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
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>AmbulanceProfileEditPage(
                                      name:nameCtrlr.text,
                                      age:ageCtrlr.text,
                                      place:placeCtrlr.text,
                                      veh_no:vehcleCtrlr.text,
                                      phone:phoneCtrlr.text,
                                    )));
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








              ],
            ),
          ),


        ) );
  }
}