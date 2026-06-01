import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/USER/Booking/selectDoctor.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Blood/blood2.dart';
import 'package:http/http.dart';

import '../../widgets/custLottie.dart';

class SelectDepartment extends StatefulWidget {
  SelectDepartment({Key? key, required this.logID, required this.type,required this.hID,required this.pid})
      : super(key: key);
  var logID, type,hID,pid;
  @override
  State<SelectDepartment> createState() => _SelectDepartmentState();
}

class _SelectDepartmentState extends State<SelectDepartment> {
  var flag = 0;
  Future<dynamic> getDoctors() async {
    var data={
      'hosptl_id':widget.hID
    };
    var response = await post(Uri.parse('${Con.url}/dept.php'),body: data);
    print(response.body);

    jsonDecode(response.body)[0]['result']=='success'
        ?flag=1
        :flag=0;
    return jsonDecode(response.body);


  }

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
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      width: 430,
                      height: 137,
                      decoration: const BoxDecoration(
                          color: Color(0xffC8C8D3),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(
                        top: 25,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.arrow_back_rounded,
                                  size: 40,
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(builder: (context) => UserHomePage()),
                                  // );
                                },
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Choose Department ',
                              style: TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      )),
                  SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                  ),
                  SingleChildScrollView(
                    child: Container(
                      height: 700,
                      child: FutureBuilder(
                          future: getDoctors(),
                          builder: (context, snapshot) {
                            if (snapshot.hasError)
                              print('Error:${snapshot.error}');
                            print('Inside department list: ${snapshot.hasData}');
                            if (!snapshot.hasData) {
                              return const Center(
                                child: Text('No Data..'),
                              );
                            }
                            return flag == 0
                                ? lottieNothing()
                                :   ListView.builder(
                              itemCount: snapshot.data.length,
                              itemBuilder: (context,index){
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: InkWell(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SelectDoctor(

                                          hID: widget.hID, logID: widget.logID, type: widget.type, pid: widget.pid,

                                      )));
                                    },
                                    child: Container(
                                        height: 100,
                                        color: Colors.white,
                                        //  padding: EdgeInsets.only(left: 50),
                                        child: Text(snapshot.data![index]['deptName'],
                                          style: TextStyle(color: Color(0xff000000), fontSize: 16,),)


                                    ),
                                  ),
                                );
                              },

                            );
                          }),
                    ),
                  ),
                ],
              ),
            )));
  }
}
