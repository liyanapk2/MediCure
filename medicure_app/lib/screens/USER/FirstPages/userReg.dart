import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/FirstPages/appindex.dart';
import 'package:medicure_app/screens/USER/FirstPages/selection.dart';

import '../../../styles/style.dart';
import '../../auth/login.dart';
import 'home.dart';

class UserRegistrationpage extends StatefulWidget {
  const UserRegistrationpage({Key? key}) : super(key: key);

  @override
  State<UserRegistrationpage> createState() => _UserRegistrationpageState();
}

class _UserRegistrationpageState extends State<UserRegistrationpage> {

  String? gender;
  var NameCtrlr=TextEditingController();
  var DateCtrlr=TextEditingController();
  var PlaceCtrlr=TextEditingController();
  var PhoneCtrlr=TextEditingController();
  var EmailCtrlr=TextEditingController();
  var PasswordCtrlr=TextEditingController();
  var ConPassCtrlr=TextEditingController();

  Future<void> sendData() async {
    var data={
      "name":NameCtrlr.text,
      "gender":gender,
      "date_of_birth":DateCtrlr.text,
      "place":PlaceCtrlr.text,
      "phone_number":PhoneCtrlr.text,
      "user_name":EmailCtrlr.text,
      "password":PasswordCtrlr.text,
      "userType":'user',
      "date":DateTime.now().toString()
    };
    var response=await post(Uri.parse('${Con.url}userreg.php'),body: data);
    print(response.body);
    print(response.statusCode);

  }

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
                                  'User Registration',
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
                                      controller: NameCtrlr,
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
                                          controller: DateCtrlr,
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
                                              labelText: "YYYY/MM/DD" //label text of field
                                          ),
                                          readOnly: true,
                                          //set it true, so that user will not able to edit text
                                          onTap: () async {
                                            DateTime? pickedDate = await showDatePicker(
                                                context: context,
                                                initialDate: DateTime.now(),
                                                //firstDate: DateTime.now().subtract(Duration(days: 0)),
                                                firstDate: DateTime(1980),
                                                //DateTime.now() - not to allow to choose before today.
                                                lastDate: DateTime(2100)
                                            );

                                            if (pickedDate != null) {
                                              print(
                                                  pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
                                              String formattedDate =
                                              DateFormat('yyyy-MM-dd').format(pickedDate);
                                              print(
                                                  formattedDate); //formatted date output using intl package =>  2021-03-16
                                              setState(() {
                                                DateCtrlr.text =
                                                    formattedDate; //set output date to TextField value.
                                              });
                                            } else {}
                                          },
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
                                      controller: PlaceCtrlr,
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
                                      controller: PhoneCtrlr,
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
                                      controller: EmailCtrlr,
                                      keyboardType: TextInputType.emailAddress,
                                      style: TextStyle(
                                        height: 0.2,
                                      ),
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          label: Text('E-mail'),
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
                                      controller: PasswordCtrlr,
                                      keyboardType: TextInputType.visiblePassword,
                                      obscureText: true,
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
                              Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller: ConPassCtrlr,
                                      keyboardType: TextInputType.visiblePassword,
                                      obscureText: true,
                                      style: TextStyle(
                                        height: 0.2,
                                      ),
                                      decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          label: Text('Confirm Password'),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                          )),
                                    ),
                                  ),
                                ],
                              ),
                              ButtonBar(
                                children: [
                                  ElevatedButton(onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(builder: (context)=>UserorHospitalPage()));
                                  }  , child: Text('CANCEL')),
                                  ElevatedButton(     onPressed: () {
                                    if(PasswordCtrlr.text==ConPassCtrlr.text){
                                      sendData();

                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  LoginPage()));
                                    }
                                    else{
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password Invalid")));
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