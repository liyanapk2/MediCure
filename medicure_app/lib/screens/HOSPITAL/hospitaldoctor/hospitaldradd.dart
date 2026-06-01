import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctorlist.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfilepage.dart';

import '../../../connect/connect.dart';

class  DoctorAddPage extends StatefulWidget {
  var hID;
  var dID;
   DoctorAddPage({Key? key,required this.hID,required this.dID}) : super(key: key);

  @override
  State<DoctorAddPage> createState() => _DoctorAddPageState();
}

class _DoctorAddPageState extends State<DoctorAddPage> {
  var lNo=TextEditingController();
  var name=TextEditingController();
  // var age=TextEditingController();
  var phone=TextEditingController();
  var quali=TextEditingController();
  var dept=TextEditingController();

  var email=TextEditingController();
  var pass=TextEditingController();
  var cpass=TextEditingController();
var selectedId;
var deptList=[];

  @override
  void initState() {
    super.initState();

  }
  Future<dynamic> sendData() async {
    var data={
      'lNo':lNo.text,
      'dName':name.text,
      'quali':quali.text,
     'did':widget.dID,
   'hsptl_id':widget.hID,

      'phone':phone.text,
      'email':email.text,
      'pass':pass.text,
      "date":DateTime.now().toString()

    };
    var response=await post(Uri.parse('${Con.url}/doctorreg.php'),body: data);
  }

 // String?gender;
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
                children: [
                  Container(
                    width: 430,
                    height: 137,
                    decoration: const BoxDecoration(
                        color: Color(0xff735353),
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(70))),
                    padding: EdgeInsets.only(top: 25, right:0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.arrow_back_sharp, size: 30,color: Colors.white),
                              onPressed: () {
                                Navigator.pop(context);
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(builder: (context) => HospitalDoctorListPage(hID: widget.hID,)),
                                // );
                              },
                            ),

                          ],
                        ),
                        SizedBox(height: 10,),
                        Text(
                          'Add Doctor Profile',
                          style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),)

                      ],
                    ),

                  ),
                  SizedBox(height: 10,),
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
                                  controller: lNo,
                                  keyboardType: TextInputType.text,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('Liscence No'),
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
                                  controller: name,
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
                          // SizedBox(height: 10,),
                          // Row(
                          //   children: [
                          //     Expanded(
                          //       child: TextFormField(
                          //         controller: age,
                          //         style: TextStyle(height: 0.2,),
                          //         keyboardType: TextInputType.name,
                          //         decoration: InputDecoration(
                          //             filled: true, fillColor: Colors.white,
                          //             // hintText: 'Enter your name',
                          //             label: Text('Age'),
                          //             border: OutlineInputBorder(
                          //               borderRadius: BorderRadius.circular(15),
                          //
                          //             )
                          //         ),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                          SizedBox(height: 10,),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: phone,
                                  style: TextStyle(height: 0.2,),
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      // hintText: 'Enter your name',
                                      label: Text('Phone number'),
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
                                  controller: quali,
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
                         // SizedBox(height: 10,),
                          // Padding(
                          //   padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                          //   child: Container(
                          //     height: 40,
                          //     width: 200,
                          //     decoration: BoxDecoration(
                          //       //  borderRadius: BorderRadius.circular(20),
                          //       color: Colors.white ,
                          //     ),
                          //     child: Padding(
                          //       padding: const EdgeInsets.only(left: 12.0),
                          //       child: DropdownButtonHideUnderline(
                          //         child: DropdownButton(
                          //
                          //             hint: Text('  --select--'),
                          //             value: selectedId,
                          //             items: deptList.map<DropdownMenuItem<String>>((e) =>
                          //                 DropdownMenuItem(
                          //                   child: Text(e['name']),
                          //                   value: e['id'].toString(),
                          //                 )).toList(),
                          //             onChanged: (val){
                          //               setState(() {
                          //                 selectedId=val;
                          //               });
                          //             }
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          SizedBox(height: 10,),



                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: email,
                                  style: TextStyle(height: 0.2,),
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      // hintText: 'Enter your name',
                                      label: Text('Email'),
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
                                  controller: pass,
                                  style: TextStyle(height: 0.2,),
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      // hintText: 'Enter your name',
                                      label: Text('Password'),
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
                                  controller: cpass,
                                  style: TextStyle(height: 0.2,),
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      // hintText: 'Enter your name',
                                      label: Text('Confirm Password'),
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
                            padding: const EdgeInsets.only(left: 220),
                            child: Row(
                              children: [
                                Container(
                                  width: 100,
                                  height: 40,
                                  color: Color(0xff611313),
                                  child: Center(
                                    child: InkWell(
                                      onTap: (){
                                        if(pass.text==cpass.text){
                                          sendData();

                                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalDRprofilePage()));
                                          setState(() {

                                          });
                                        }
                                        else{
                                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password Mismatch found")));
                                        }



                                      //  Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalDRprofilePage()));
                                      },
                                      child: Text(
                                        'Add',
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


          ) ),
    );
  }
}