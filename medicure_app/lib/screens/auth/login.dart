import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/DOCTOR/doctorHome.dart';
import 'package:medicure_app/screens/DOCTOR/doctorIndexHome.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/FirstPages/selection.dart';

import '../../connect/connect.dart';
import '../HOSPITAL/hospitalhome.dart';
import '../widgets/custSnackBar.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var emailCtrlr = TextEditingController();
  var passwordCtrlr = TextEditingController();
  var userType;

  //List users=['user','hospital','doctor','ambulance'];
  List users=['user','hospital','doctor'];
  var flag=0;
  @override
  void initState(){
    super.initState();

  }
  Future<dynamic> signIn() async {
    var data = {
      "email": emailCtrlr.text,
      "password": passwordCtrlr.text,
      "userType":userType
    };
    var response = await post(Uri.parse('${Con.url}login.php'), body: data);
    print(response.body);
    print(response.statusCode);
    var loginID;
    loginID=jsonDecode(response.body)['login_id'];
    print(loginID);
    if(response.statusCode==200){
      if(jsonDecode(response.body)['message']=='User Successfully Logged In') {
        flag = 1;
        print('flag value:$flag');
        print(loginID);

        if (flag == 1) {
          ScaffoldMessenger.of(context).showSnackBar(
              snackMsg('Logged In ...'));
          print(loginID);

          userType=='user'?
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => UserHomePage(

               logID: loginID,
              ))):

          userType=='doctor'?

          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => DoctorIndexHome(

                logID: loginID,
              ))):
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => HospitalHomePage(

                logID: loginID,
              )));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              errorSnackMsg('Enter valid Credentials ! Login Failed...'));
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => LoginPage()));
        }
      }


      else {

        ScaffoldMessenger.of(context).showSnackBar(
            errorSnackMsg('Enter valid Credentials !\n Login Failed...'));
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => LoginPage()));
      }
      return jsonDecode(response.body);



    }
    else{
      return Center(child: CircularProgressIndicator());
    }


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
                  Text(
                    'M',
                    style: TextStyle(color: Color(0xff5E2626), fontSize: 200),
                  ),
                  Text(
                    'MediCure',
                    style: TextStyle(color: Color(0xffFFFFFF), fontSize: 70),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,

                    height: 500,
                    decoration: BoxDecoration(
                        color: Color(0xff9594AE),
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(180),
                            topRight: Radius.circular(180))),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [

                        SizedBox(
                          height: 50,
                        ),
                        Text('Login',
                            style: TextStyle(color: Color(0xff5E2626), fontSize: 40, fontWeight: FontWeight.bold)),
                        SizedBox(
                          height: 30,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                          child: Container(
                            height: 40,
                            width: 200,
                            child: TextFormField(

                              controller: emailCtrlr,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(

                                  border: InputBorder.none,
                                  hintText: 'Email',
                                //label: Text('Email'),
                                  filled: true, fillColor: Colors.white),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                          child: Container(
                            height: 40,
                            width: 200,
                            child: TextFormField(
                              controller: passwordCtrlr,
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: true,
                              decoration: InputDecoration(
                                  border: InputBorder.none,

                                    hintText: 'Password',
                                //  label: Text('Password'),
                                  filled: true, fillColor: Colors.white),
                             // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        SizedBox(height: 5,),
                        Padding(
                          padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                          child: Container(
                            height: 40,
                            width: 200,
                            decoration: BoxDecoration(
                              //  borderRadius: BorderRadius.circular(20),
                              color: Colors.white ,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton(

                                    hint: Text('  --select--'),
                                    value: userType,
                                    items: users.map((e) => DropdownMenuItem(child: Text(e),value: e,)).toList(),
                                    onChanged: (val){
                                      setState(() {
                                        userType=val;
                                      });
                                    }
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 30,),
                        // ElevatedButton(onPressed: (){}, child: Text('Submit')),
                        InkWell(
                          onTap: (){
                            if(emailCtrlr.text == "" && passwordCtrlr == "" && userType != null){
                              ScaffoldMessenger.of(context).showSnackBar(
                                  errorSnackMsg('All fields required...'));
                            }



                        if( userType != null){


                            if (emailCtrlr.text != "" || passwordCtrlr != "") {
                              signIn();
                              print('Flag inside button $flag');
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  errorSnackMsg('Invalid Credential'));
                              Navigator.pushReplacement(context,
                                  MaterialPageRoute(
                                      builder: (context) => LoginPage()));
                            }

                          }
                        else{
                          ScaffoldMessenger.of(context).showSnackBar(
                              errorSnackMsg('select user...'));
                          throw Exception('select user');
                        }

                            setState(() {
                            }  );
                           // Navigator.push(context, MaterialPageRoute(builder: (context)=>UserHomePage()));
                          },
                          child: Container(
                              width: 200,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color:  Color(0xff113f8a),
                              ),
                              child:Center(child: Text('Login',style: TextStyle(color: Colors.white,fontSize: 20),))

                          ),

                        ),
                        TextButton(
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => UserorHospitalPage()));
                              //  print(emailController.text);
                            },
                            child: RichText(
                              text: TextSpan(
                                  text: 'Not Registered Yet?',
                                  style:TextStyle( color:  Color(0xff113f8a),),
                                  children: [
                                    TextSpan(
                                        text: ' Sign Up',
                                        style:TextStyle(
                                            color:Color(0xff5E2626), fontSize: 18,fontWeight: FontWeight.bold))
                                  ]),
                            ))

                      ],
                    ),
                  )
                ],
              ),
            ),
          )),
    );
  }
}
