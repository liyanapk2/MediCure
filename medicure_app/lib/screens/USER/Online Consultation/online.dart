import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/Online2.dart';
import 'package:http/http.dart';

import '../../widgets/custSnackBar.dart';
import 'meetLinkPage.dart';


class OnlinePage extends StatefulWidget {
   OnlinePage({Key? key,required this.logID,required this.bid}) : super(key: key);
var logID;
var bid;
  @override
  State<OnlinePage> createState() => _OnlinePageState();
}

class _OnlinePageState extends State<OnlinePage> {
//var hospital;
var link;
var pass=TextEditingController();
var regNo=TextEditingController();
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


        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => MeetLinkPage(

              logID: widget.logID,pid:regNo.text,bid:widget.bid

            )));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            errorSnackMsg('Enter valid Credentials ! Login Failed...'));
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => OnlinePage(
                logID: widget.logID,
                bid: widget.bid,

            )));
      }
    }


    else {

      ScaffoldMessenger.of(context).showSnackBar(
          errorSnackMsg('Enter valid Credentials !\n Login Failed...'));
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => OnlinePage(
              logID: widget.logID,
            bid: widget.bid,
          )));
    }
    return jsonDecode(response.body);



  }
  else{
    return Center(child: CircularProgressIndicator());
  }  }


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
        Color(0xff8cabde),
    Color(0xff113f8a),
    Color(0xff031b41),
    ],
    ),
    ),
    child: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
      Container(
      width: 430,
      height: 137,
      decoration: const BoxDecoration(
      color: Color(0xffC8C8D3),
      borderRadius: BorderRadius.only(
      bottomRight: Radius.circular(70))),
      padding: EdgeInsets.only(top: 25, right: 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back_rounded, size: 40,),
          onPressed: () {
            Navigator.pop(context);
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (context) => UserHomePage()),
            // );
          },
        ),
        SizedBox(height: 10,),
      Padding(
        padding: const EdgeInsets.only(left: 5),
        child: Text(
        'Online Consultation',
        style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
      )
      ],
      )
      ),
        // Center(
        //   child: Container(
        //     child: Center(
        //       child:
        //       Column(
        //         children: [
        //           Text('Tap on the below link to join the meet'),
        //           SizedBox(height: 20,),
        //           Text('$link'),
        //         ],
        //       )
        //     ),
        //   ),
        // )
        Padding(
          padding: const EdgeInsets.only(left: 25.0,right: 25,top: 250),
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

        // Padding(
        //   padding: const EdgeInsets.all(15.0),
        //   child: TextFormField(
        //     decoration:const InputDecoration(
        //         hintText: 'Search Hospital',
        //         filled: true, fillColor: Colors.white,
        //         suffixIcon: Icon(Icons.search),
        //         border: OutlineInputBorder(
        //             borderSide: BorderSide()
        //
        //         )
        //     ),
        //   ),
        // ),
        //
        // SizedBox(height: 10,),
        // Padding(
        //    padding: const EdgeInsets.only (left: 8.0),
        //    child: const Text(
        //       'Select Hospital',
        //       style: TextStyle(color: Color(0xffEEE9F2), fontSize: 24, fontWeight: FontWeight.bold),
        //     ),
        //  ),
        // SingleChildScrollView(
        //   child: Container(
        //     height:700 ,
        //     child: FutureBuilder(
        //       future: getData(),
        //       builder: (context,snapshot) {
        //         if (snapshot.hasData) {
        //           return ListView.builder(
        //             itemCount: snapshot.data.length,
        //             itemBuilder: (context, index) {
        //               return Padding(
        //                 padding: const EdgeInsets.only(bottom: 8.0, left: 15, right: 15),
        //                 child: Container(
        //                   width: 390,
        //                   height: 70,
        //                   color: Colors.white,
        //                   // padding: EdgeInsets.only(left:8),
        //                   child: Row(
        //                     children: [
        //                       Container(
        //                         height: 70,
        //                         width: 96,
        //                         color: Colors.grey,
        //                         child: snapshot.data[index]['img']==''?Container(
        //                           child: Icon(Icons.home,size: 50,color: Colors.black38,),
        //                         ):Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
        //                       ),),
        //                       Expanded(
        //                         child: InkWell(
        //                           onTap: () {
        //                             print(index);
        //                             Navigator.push(context, MaterialPageRoute(
        //                                 builder: (context) => OnlinePage2(
        //                                   hospitalIndex: index,
        //                                   hospitalName:snapshot.data![index]['hsptl_name']
        //                                 )));
        //                           },
        //                           child: Container(
        //
        //                             color: Colors.white,
        //                             padding: EdgeInsets.only(left: 40, top: 10),
        //                             child: Column(
        //                               mainAxisAlignment: MainAxisAlignment
        //                                   .start,
        //                               crossAxisAlignment: CrossAxisAlignment
        //                                   .start,
        //                               children: [
        //                                 Text(snapshot.data![index]['hsptl_name'],
        //                                   style: TextStyle(
        //                                       color: Color(0xff000000),
        //                                       fontSize: 20,
        //                                       fontWeight: FontWeight.bold),),
        //                                 SizedBox(height: 5,),
        //                                 Text( snapshot.data![index]['place'],
        //                                   style: TextStyle(
        //                                     color: Color(0xff000000),
        //                                     fontSize: 16,),),
        //                               ],
        //                             ),
        //                           ),
        //                         ),
        //                       ),
        //                     ],
        //
        //                   ),
        //                 ),
        //               );
        //             },
        //
        //           );
        //         }
        //         else{
        //         return Text('Could not load');
        //         };
        //       }
        //
        //     ),
        //   ),
        // ),




      ],
      ),
    )
    )
    );
  }
}


