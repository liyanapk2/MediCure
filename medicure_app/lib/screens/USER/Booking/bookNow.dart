import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/USER/Booking/patientReg.dart';
import 'package:medicure_app/screens/USER/Booking/selectHospital.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/online.dart';

import '../../../connect/connect.dart';
import '../../auth/login.dart';
import '../../widgets/custSnackBar.dart';
import '../Blood/blood.dart';
import 'selectHospitalOffline.dart';
import '../Booking/bookiingHome.dart';
import '../Emergency/done.dart';
import '../Notification/notification.dart';
import '../profile/prfile2.dart';
import '../profile/profileform.dart';

class BookNowPage extends StatefulWidget {
  var logID;
  var type;
  BookNowPage({Key? key,required this.logID,required this.type}) : super(key: key);
  @override
  State<BookNowPage> createState() => _BookNowPageState();
}


class _BookNowPageState extends State<BookNowPage> {
  var regNo=TextEditingController();
  var pass=TextEditingController();
var flag;


  Future<dynamic> sendData() async {
    print(regNo.text);
    print(pass.text);
    var data={
      'pid':regNo.text,
      'pass':pass.text,
    };
    var response= await post(Uri.parse('${Con.url}/patientLogin.php'),body: data);
    print(response.body);

    if(response.statusCode==200){
      if(jsonDecode(response.body)['result']=='success') {
        flag = 1;
        print('flag value:$flag');
        print(widget.logID);

        if (flag == 1) {
          ScaffoldMessenger.of(context).showSnackBar(
              snackMsg('Logged In ...'));
          print(widget.logID);

switch(widget.type){
  case 'Online': Navigator.pushReplacement(context,
      MaterialPageRoute(builder: (context) => SelectHospital(

        logID: widget.logID,
        type: widget.type,
        pid: regNo.text,
      )));break;
       case 'Offline': Navigator.pushReplacement(context,
      MaterialPageRoute(builder: (context) => SelectHospitalOffline(

        logID: widget.logID,
        type: widget.type,
        pid: regNo.text,
      )));break;

}

        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              errorSnackMsg('Enter valid Credentials ! Login Failed...'));
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => BookNowPage(
                  logID: widget.logID, type: widget.type)));
        }
      }


      else {

        ScaffoldMessenger.of(context).showSnackBar(
            errorSnackMsg('Enter valid Credentials !\n Login Failed...'));
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => BookNowPage(
                logID: widget.logID, type: widget.type)));
      }
      return jsonDecode(response.body);



    }
    else{
      return Center(child: CircularProgressIndicator());
    }  }



  @override
  void initState(){
    super.initState();
    print("Inside booking Page ${widget.logID}");

    setState(() {

    });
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
            child:  Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  SizedBox(
                    height: 50,
                  ),
                  Text(widget.type,
                      style: TextStyle(color: Color(0xff5E2626), fontSize: 40, fontWeight: FontWeight.bold)),
                  Text('Booking',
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

                       controller: regNo,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(

                            border: InputBorder.none,
                           hintText: 'Enter your Reg No.',
                            //label: Text('RegNo'),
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

                       controller: pass,
                        keyboardType: TextInputType.text,
                        obscureText: true,
                        decoration: InputDecoration(

                            border: InputBorder.none,
                           hintText: 'Enter your Password.',
                            //label: Text('Password'),
                            filled: true, fillColor: Colors.white),
                      ),
                    ),
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                  //   child: Container(
                  //     height: 40,
                  //     width: 200,
                  //     child: TextFormField(
                  //      // controller: passwordCtrlr,
                  //       keyboardType: TextInputType.visiblePassword,
                  //       obscureText: true,
                  //       decoration: InputDecoration(
                  //           border: InputBorder.none,
                  //
                  //           hintText: 'Password',
                  //           //  label: Text('Password'),
                  //           filled: true, fillColor: Colors.white),
                  //       // textAlign: TextAlign.center,
                  //     ),
                  //   ),
                  // ),
                  // SizedBox(height: 5,),
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20),
                  //   child: Container(
                  //     height: 40,
                  //     width: 200,
                  //     decoration: BoxDecoration(
                  //       //  borderRadius: BorderRadius.circular(20),
                  //       color: Colors.white ,
                  //     ),
                  //   ),
                  // ),
                  SizedBox(height: 30,),
                  // ElevatedButton(onPressed: (){}, child: Text('Submit')),
                  InkWell(
                    onTap: (){
                     // sendData();
                      if(regNo.text.isNotEmpty && pass.text.isNotEmpty){
                        sendData();
                      }
                      else{
                        ScaffoldMessenger.of(context).showSnackBar(
                            errorSnackMsg('All fields required...'));

                      }


                    },

                    child: Container(
                        width: 200,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color:  Color(0xff113f8a),
                        ),
                        child:Center(child: Text('Submit',style: TextStyle(color: Colors.white,fontSize: 20),))

                    ),

                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => PatientRegistration(
                              uid: widget.logID,
                            )));
                        //  print(emailController.text);
                      },
                      child: RichText(
                        text: TextSpan(
                            text: ' New Here ?',
                            style:TextStyle( color:  Colors.white,),
                            children: [
                              TextSpan(
                                  text: ' Register ',
                                  style:TextStyle(
                                      color:Color(0xff5E2626), fontSize: 18,fontWeight: FontWeight.bold))
                            ]),
                      ))

                ],
              ),
            ),

        ),
      ),
    );
  }
}
