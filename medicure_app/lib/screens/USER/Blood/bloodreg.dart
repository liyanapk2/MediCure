import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/USER/Blood/blood.dart';

import '../../../connect/connect.dart';

class  BloodRegistrationPage extends StatefulWidget {
  const BloodRegistrationPage({Key? key}) : super(key: key);

  @override
  State<BloodRegistrationPage> createState() => _BloodRegistrationPageState();
}

class _BloodRegistrationPageState extends State<BloodRegistrationPage> {

  String?gender;
  var nameCtrlr=TextEditingController();
  var placeCtrlr=TextEditingController();
 var age=TextEditingController();
  var phoneCtrlr=TextEditingController();
  var emailCtrlr=TextEditingController();
  var wght=TextEditingController();
  var blood=TextEditingController();
  Future<void> sendData() async {
    var data={
        "gender":gender,
      "uname":nameCtrlr.text,
      "place":placeCtrlr.text,
      "age":age.text,
      "phone":phoneCtrlr.text,
      "email":emailCtrlr.text,
      "blood":blood.text,
      "wght":wght.text

    };

    var response=await post(Uri.parse('${Con.url}donation.php'),body: data);
    print(response.body);
    print(response.statusCode);
    if(jsonDecode(response.body)['result']=='Success'){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registered..')));
      Navigator.push(context, MaterialPageRoute(builder: (context)=>BloodPage()));

    }
    else
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to Register..')));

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
                  Color(0xff8cabde),
                  Color(0xff113f8a),
                  Color(0xff031b41),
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
                          color: Color(0xffC8C8D3),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(top: 20, left: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            icon: Icon(Icons.arrow_back_sharp, size: 40,),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => BloodPage()),
                              );
                            },
                          ),
                          SizedBox(height: 15,),
                          Text(
                            'Registration',
                            style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),)

                        ],
                      )

                  ),
                  SizedBox(height: 15,),
                  Text('Fill your details.',
                  style: TextStyle(color: Color(0xff000000),fontSize: 20, fontWeight: FontWeight.bold),),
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
                                  controller:nameCtrlr,
                                  style: TextStyle(height: 0.2,),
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
                                child: RadioListTile(
                                  onChanged: (val){
                                    setState(() {
                                      gender=val;

                                    });
                                  },
                                  value: 'male',
                                  groupValue: gender,
                                  title: Text('Male'),


                                ),
                              ),
                               Expanded(
                                 child: RadioListTile(
                                  onChanged: (val){
                                    setState(() {
                                      gender=val;

                                    });
                                  },
                                  value: 'female',
                                  groupValue: gender,
                                  title: Text('Female'),


                              ),
                               ),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            children: [

                              Expanded(
                                child: TextFormField(
                                  controller:age,

                                  keyboardType: TextInputType.datetime,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('DD/MM/YYYY'),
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
                                  controller:placeCtrlr,

                                  keyboardType: TextInputType.text,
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
                                  controller:phoneCtrlr,

                                  keyboardType: TextInputType.phone,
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
                                  controller:emailCtrlr,

                                  keyboardType: TextInputType.emailAddress,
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
                                  controller:wght,

                                  keyboardType: TextInputType.number,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('weight'),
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
                          controller:blood,

                                  keyboardType: TextInputType.text,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('Blood group'),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),

                                      )
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 30,),
                          Padding(
                            padding: const EdgeInsets.only(left: 100),
                            child: Row(
                              children: [
                                Container(
                                  width: 130,
                                  height: 40,
                                  color: Color(0xff264370),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 24, top: 4),
                                    child:
                                    InkWell(
                                      onTap: (){
                                        setState(() {
                                          sendData();
                                        });
                                      },
                                      child: Text(

                                        'Submit',
                                        style: TextStyle(color: Color(0xffFFFFFF), fontSize: 25, fontWeight: FontWeight.bold),),
                                    ),
                                  ),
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