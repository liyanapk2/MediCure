import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambprfledit.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambulance.dart';
import 'package:http/http.dart';

class  AmbulanceRegisterPage extends StatefulWidget {
   AmbulanceRegisterPage({Key? key,required this.hID}) : super(key: key);
var hID;
  @override
  State<AmbulanceRegisterPage> createState() => _AmbulanceRegisterPageState();
}

class _AmbulanceRegisterPageState extends State<AmbulanceRegisterPage> {
  String?gender;
  var nameCtrlr=TextEditingController();
  var ageCtrlr=TextEditingController();
  var placeCtrlr=TextEditingController();
  var vehcleCtrlr=TextEditingController();
  var phoneCtrlr=TextEditingController();
  var emailCtrlr=TextEditingController();
  var pswrdCtrlr=TextEditingController();
  var cpswrdCtrlr=TextEditingController();


  Future<void> sendData() async {
    var data={
      "name":nameCtrlr.text,
      "age":ageCtrlr.text,
      "place":placeCtrlr.text,
      "vhcl_no":vehcleCtrlr.text,
      "phn_no":phoneCtrlr.text,
      "email":emailCtrlr.text,
      "password":pswrdCtrlr.text,
    'hsptl_id':widget.hID,
      "date":DateTime.now().toString()


    };
    var response=await post(Uri.parse('${Con.url}ambulancereg.php'),body: data);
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
                          IconButton(
                            icon: Icon(Icons.arrow_back_sharp, size: 40, color: Color(0xffFFFFFF),),
                            onPressed: () {
                              Navigator.pop(context);
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(builder: (context) => AmbulancePage()),
                              // );
                            },
                          ),
                          SizedBox(height: 5,),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Text(
                              'Add Ambulance Details',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )

                        ],
                      )

                  ),
                  // Padding(
                  //   padding: const EdgeInsets.only(right: 280, top: 20),
                  //   child: Text('Details',
                  //   style: TextStyle(color: Color(0xffFFFFFF), fontSize: 30, fontWeight: FontWeight.bold),),
                  // ),
                  SizedBox(height: 10,),
                  Container(
                    width: 390,
                    height: 560,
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
                                  keyboardType: TextInputType.number,
                                  controller: ageCtrlr,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('Age'),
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
                          SizedBox(height: 10,),Row(
                            children: [

                              Expanded(
                                child: TextFormField(
                                  keyboardType: TextInputType.text,
                                  controller: vehcleCtrlr,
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
                            padding: const EdgeInsets.only(left: 240),
                            child: Row(
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 100,
                                      height: 40,
                                      color: Color(0xff611313),
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 24, top: 5),
                                        child: InkWell(
                                          onTap: (){
                                            sendData();
                                            print(nameCtrlr.text);
                                            print(ageCtrlr.text);
                                            print(placeCtrlr.text);
                                            print(vehcleCtrlr.text);
                                            print(phoneCtrlr.text);
                                            print(emailCtrlr.text);
                                            print(pswrdCtrlr.text);
                                            print(cpswrdCtrlr.text);
                                            Navigator.pop(context);
                                            // Navigator.push(context, MaterialPageRoute(builder: (context)=>AmbulanceProfileEditPage(
                                            //   name:nameCtrlr.text,
                                            //   age:ageCtrlr.text,
                                            //   place:placeCtrlr.text,
                                            //   veh_no:vehcleCtrlr.text,
                                            //   phone:phoneCtrlr.text,
                                            // )));
                                          },
                                          child: Text(
                                            'Add',
                                            style: TextStyle(color: Color(0xffFFFFFF), fontSize: 25, fontWeight: FontWeight.bold),),
                                        ),
                                      // ),
                                    ),
                                    )],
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