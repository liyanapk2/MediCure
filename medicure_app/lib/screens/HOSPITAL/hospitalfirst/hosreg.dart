import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/auth/login.dart';

import '../../USER/FirstPages/appindex.dart';
import '../../USER/FirstPages/selection.dart';

class  HospitalRegisterPage extends StatefulWidget {
  const HospitalRegisterPage({Key? key}) : super(key: key);

  @override
  State<HospitalRegisterPage> createState() => _HospitalRegisterPageState();
}

class _HospitalRegisterPageState extends State<HospitalRegisterPage> {
  String?gender;
  var nameCtrlr=TextEditingController();
  var placeCtrlr=TextEditingController();
  var pinCtrlr=TextEditingController();
  var phoneCtrlr=TextEditingController();
  var emailCtrlr=TextEditingController();
  var lno=TextEditingController();
  var pswrdCtrlr=TextEditingController();
  var cpswrdCtrlr=TextEditingController();
  Future<void> sendData() async {
    var data={

      "lno":lno.text,
      "hspt_name":nameCtrlr.text,
      "place":placeCtrlr.text,
      "pin":pinCtrlr.text,
      "phone_number":phoneCtrlr.text,
      "email":emailCtrlr.text,
      "pswrd":pswrdCtrlr.text,
      "userType":'hospital',
      "date":DateTime.now().toString()

    };

    var response=await post(Uri.parse('${Con.url}hospitalreg.php'),body: data);

    print(response.body);
    print(response.statusCode);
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
                children: [
                  Container(
                      width: MediaQuery.of(context).size.width,
                    height: 137,
                    decoration: const BoxDecoration(
                        color: Color(0xff735353),
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(60))),
                    padding: EdgeInsets.only(top: 20, left: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => AppIndex()));
                            },
                            icon: Icon(Icons.arrow_back_sharp, size: 40, color: Colors.white)),

                      //  Icon(Icons.arrow_back_sharp, size: 40, color: Colors.white,),
                        SizedBox(height: 15,),
                        Text(
                          'Hospital Registration',
                        style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),)

                      ],
                    )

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
                          SizedBox(height: 10,),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                 style: TextStyle(height: 0.2,),
                                  controller: lno,
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                 // hintText: 'Enter your name',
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
                                 style: TextStyle(height: 0.2,),
                                  controller: nameCtrlr,
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                 // hintText: 'Enter your name',
                                    label: Text('Name'),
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
                                  controller: placeCtrlr,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('Place Name'),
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
                                  keyboardType: TextInputType.number,
                                  controller: pinCtrlr,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('Pin-Code'),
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
                                  keyboardType: TextInputType.phone,
                                  controller: phoneCtrlr,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('Phone Number'),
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
                                  keyboardType: TextInputType.emailAddress,
                                  controller: emailCtrlr,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('E-mail'),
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
                                  keyboardType: TextInputType.visiblePassword,
                                  controller: pswrdCtrlr,
                                  obscureText: true,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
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
                                  keyboardType: TextInputType.visiblePassword,
                                  controller: cpswrdCtrlr,
                                  obscureText: true,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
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
                            padding: const EdgeInsets.only(left: 10),
                            child: Row(
                              children: [
                                SizedBox(height: 60,),
                                Row(
                                  children: [
                                    Container(
                                      width: 130,
                                      height: 40,
                                      color: Color(0xff502524),
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 24, top: 5),
                                        child:
                                        InkWell(
                                          onTap: (){
                                            Navigator.push(context, MaterialPageRoute(builder: (context)=>UserorHospitalPage()));
                                          },
                                          child: Text(
                                              'Cancel',
                                          style: TextStyle(color: Color(0xffFFFFFF), fontSize: 25, fontWeight: FontWeight.bold),),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 60,),
                                    Container(
                                      width: 130,
                                      height: 40,
                                      color: Color(0xff502524),
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 24, top: 5),
                                        child: InkWell(
                                          onTap: (){
                                            if(nameCtrlr.text.isNotEmpty && emailCtrlr.text.isNotEmpty && phoneCtrlr.text.isNotEmpty&& pinCtrlr.text.isNotEmpty && pswrdCtrlr.text.isNotEmpty){
                                              if(pswrdCtrlr.text==cpswrdCtrlr.text){
                                                sendData();
                                                Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                                              }
                                              else{
                                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password Invalid")));
                                              }

                                            }else{
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("All Fields Required ...")));

                                            }







                                              // name:nameCtrlr.text,
                                              // place:placeCtrlr.text,

                                          },
                                          child: Text(
                                            'Submit',
                                            style: TextStyle(color: Color(0xffFFFFFF), fontSize: 25, fontWeight: FontWeight.bold),),
                                        ),
                                      ),
                                    ),

                                  ],
                                )
                              ],
                            ),

                          )

                        ],
                      ),
                    ),





                  )


                ],
              ),
            ),

          )

      ),
    );
  }
}