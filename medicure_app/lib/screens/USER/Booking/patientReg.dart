import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/FirstPages/appindex.dart';
import 'package:medicure_app/screens/USER/FirstPages/selection.dart';

import '../../../styles/style.dart';
import '../../auth/login.dart';

class PatientRegistration extends StatefulWidget {
   PatientRegistration({Key? key,required this.uid}) : super(key: key);
var uid;
  @override
  State<PatientRegistration> createState() => _PatientRegistrationState();
}

class _PatientRegistrationState extends State<PatientRegistration> {

  String? gender;
  String? bloodType;
  List bloodList=['O+','A+','B+','AB+','O-','A-','B-','AB-','ABO','RH-'];
  var patient_id;
  var pass;
  var name=TextEditingController();
  var age=TextEditingController();
  var place=TextEditingController();
  var phone=TextEditingController();
  var address=TextEditingController();
  var password=TextEditingController();

  Future<void> sendData() async {
    var data={
      "name":name.text,
      "gender":gender,
      "age":age.text,
      "place":place.text,
      "phone":phone.text,
      "blood":bloodType,
      "address":address.text,
      "pass":password.text,
      "user_id":widget.uid,
      "date":DateTime.now().toString(),

    };
    var response=await post(Uri.parse('${Con.url}patientReg.php'),body: data);

    print(response.body);
    print(response.statusCode);

    patient_id= jsonDecode(response.body)['RegNo'];
    print(patient_id);
    if(jsonDecode(response.body)['result']=='Success'){

      Navigator.pop(context);
      showDialog(context: context, builder: (context){
        return AlertDialog(
          title: Column(
            children: [
              Text('RegNo. : ${patient_id.toString()}'),
              Text('Password. : ${password.text}'),
            ],
          ),
          content: Text('This is your Registration Number and Password . Always use this to book an appointment through this App. Thank You !! '),
          actions: [
            TextButton(onPressed: (){
             // getData();
              Navigator.pop(context);
            }, child:Text('Ok') )
          ],
        );
      });
    // getData();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(' Registeration Success....')));
    }else{
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(' Failed to register !!....')));
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => PatientRegistration(uid: widget.uid,)));
    }
  }
  // Future<void> getData() async {
  //   var data={
  //     "pid":patient_id,
  //
  //   };
  //   var response=await post(Uri.parse('${Con.url}getPatientPass.php'),body: data);
  //
  //   print(response.body);
  //   print(response.statusCode);
  //
  //   pass= jsonDecode(response.body)['Password'];
  //   print(patient_id);
  //   if(jsonDecode(response.body)['result']=='Success'){
  //
  //     Navigator.pop(context);
  //     showDialog(context: context, builder: (context){
  //       return AlertDialog(
  //         title: Text('Password :${pass}'),
  //         content: Text('This is your Password. Always use this password to book an appointment through this App. Thank You !! '),
  //         actions: [
  //           TextButton(onPressed: (){
  //             Navigator.pop(context);
  //           }, child:Text('Ok') )
  //         ],
  //       );
  //     });
  //
  //   }else{
  //     ScaffoldMessenger.of(context)
  //         .showSnackBar(SnackBar(content: Text(' Failed to register !!....')));
  //     Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(
  //             builder: (context) => PatientRegistration(uid: widget.uid,)));
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: Container(
              height: double.infinity,
              width: double.infinity,
              decoration: sBody,
              child: SingleChildScrollView(
                child: Column(
                    children: [
                      Container(
                          height: 137,
                          width: MediaQuery.of(context).size.width,
                          decoration: containerWhite,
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
                                    icon: Icon(Icons.arrow_back_sharp,size: 40,)),
                                SizedBox(height: 15,),
                                Text(
                                  'Patient Registration',
                                  style: TextStyle(
                                    // color: Color(0xff000000),
                                      color: Colors.black87,
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold),
                                ),
                              ])
                      ),
                      SizedBox(height: 15,),
                      Container(
                        width: 390,
                        height:600,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xffEEE9F2),
                        ),
                        padding: EdgeInsets.only(right: 20, left: 20, top: 15),
                        child: ListView(
                            shrinkWrap: true,
                            children:[
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: name,
                                      style: TextStyle(
                                        height: 0.2,
                                      ),
                                      keyboardType: TextInputType.name,
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          // hintText: 'Enter your name',
                                          label: Text('Name'),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                          )),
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
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                  children: [
                                    Expanded(
                                        child: TextFormField(
                                          controller: age,
                                          keyboardType: TextInputType.datetime,
                                          style: TextStyle(
                                            height: 2,
                                          ),
                                          // decoration: InputDecoration(
                                          //     filled: true,
                                          //     fillColor: Colors.white,
                                          //     label: Text('DD/MM/YYYY'),
                                          //     border: OutlineInputBorder(
                                          //       borderRadius: BorderRadius.circular(15),
                                          //     )),
                                          //
                                          //editing controller of this TextField
                                          decoration: InputDecoration(
                                              filled: true,
                                              fillColor: Colors.white,
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(15),
                                              ),
                                              //icon of text field
                                              labelText: "Age" //label text of field
                                          ),

                                          //set it true, so that user will not able to edit text

                                        )
                                    ),
                                  ]
                              ),


                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: place,
                                      keyboardType: TextInputType.text,
                                      style: TextStyle(
                                        height: 0.2,
                                      ),
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          label: Text('Place Name'),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                          )),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: address,
                                      keyboardType: TextInputType.text,
                                      style: TextStyle(
                                        height: 0.2,
                                      ),
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          label: Text('Address'),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                          )),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: phone,
                                      keyboardType: TextInputType.phone,
                                      style: TextStyle(
                                        height: 0.2,
                                      ),
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          label: Text('Phone Number'),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                          )),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: password,
                                      keyboardType: TextInputType.phone,
                                      style: TextStyle(
                                        height: 0.2,
                                      ),
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          label: Text('Password'),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                          )),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                                child: Container(
                                  height: 40,
                                  width: 250,
                                  decoration: BoxDecoration(
                                    //  borderRadius: BorderRadius.circular(20),
                                    color: Colors.white ,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 12.0),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton(

                                          hint: Text('  --select--'),
                                          value: bloodType,
                                          items: bloodList.map((e) => DropdownMenuItem(child: Text(e),value: e,)).toList(),
                                          onChanged: (val){
                                            setState(() {
                                              bloodType=val as String?;
                                            });
                                          }
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              ButtonBar(
                                children: [
                                  ElevatedButton(onPressed: (){
                                    Navigator.pop(context);
                                  }  , child: Text('CANCEL')),
                                  ElevatedButton(     onPressed: () {
                                    if(name.text.isNotEmpty && age.text.isNotEmpty && place.text.isNotEmpty && address.text.isNotEmpty && gender!.isNotEmpty && bloodType!.isNotEmpty && phone.text.isNotEmpty ){
                                      sendData();

                                     // Navigator.pop(context);
                                    }
                                    else{
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("All Fields Required...")));
                                    }

                                  },
                                      child: Text('SUBMIT')),
                                ],
                              )
                            ]
                        ),
                      ),
                    ]),
              )
          )
      ),
    );
  }
}