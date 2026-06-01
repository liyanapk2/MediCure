import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctor1.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldradd.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldrprfl.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:http/http.dart';


class HospitalDepartmentList extends StatefulWidget {
  var hID;
  HospitalDepartmentList({Key? key,required this.hID}) : super(key: key);

  @override
  State<HospitalDepartmentList> createState() => _HospitalDepartmentListState();
}


class _HospitalDepartmentListState extends State<HospitalDepartmentList> {
 var name=TextEditingController();
  var hosptl_id=2;
  Future<dynamic> getDept() async {
    var data={
      'hosptl_id':widget.hID
    };
    var response = await post(Uri.parse('${Con.url}/dept.php'),body: data);
    print(response.body);

    if(response.statusCode==200){
      if(jsonDecode(response.body)[0]['result']=='success'){

        return jsonDecode(response.body);
      }else
        Center(child: Text('Nothing to show'),);

    }


    else
      throw Exception('Unable to load Data');


  }
  Future<dynamic> add() async {
    var data={
      'hosptl_id':widget.hID,
      'hName':name.text,
    };
    var response = await post(Uri.parse('${Con.url}/addDept.php'),body: data);
    print(response.body);

    if(response.statusCode==200){

        return jsonDecode(response.body);
      }

    else
      throw Exception('Failed to add Data');



  }
@override
void initState(){
    super.initState();
    getDept();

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
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      width: 430,
                      height: 137,
                      decoration: const BoxDecoration(
                          color: Color(0xff735353),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(top: 25, right: 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back_rounded, size: 30, color: Colors.white,),
                                onPressed: () {
                                  Navigator.pop(context);
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                                  // );
                                },
                              ),
                              SizedBox(width: 180,),
                              OutlinedButton(onPressed: (){

                                showDialog(context: context, builder: (context){
                                  return Container(
                                    height: 200,
                                    child: AlertDialog(
                                      //      icon: Icon(Icons.warning_amber,color: Colors.blue,),
                                      content: TextFormField(
                                        keyboardType: TextInputType.text,
                                        controller: name,
                                        style: TextStyle(height: 0.2,),
                                        decoration: InputDecoration(
                                            filled: true, fillColor: Colors.white,
                                            label: Text('Department'),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(15),

                                            )
                                        ),
                                      ),
                                      actions: [
                                        TextButton(onPressed: (){
                                          if(name.text.isNotEmpty){
                                            add();
                                            setState(() {

                                            });
                                            Navigator.pop(context);
                                          }
                                          else{
                                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to Add')));
                                            Navigator.pop(context);
                                          }


                                        }, child: Text('Add')),
                                        TextButton(onPressed: (){

                                          Navigator.pop(context);


                                        }, child: Text('cancel')),

                                      ],
                                    ),
                                  );
                                });

                              }, child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,

                                children: [
                                  Icon(Icons.add),
                                  Text('Departments'),
                                ],
                              )),

                              // IconButton(
                              //   icon: Icon(Icons.add, size: 35, color: Colors.white,),
                              //   onPressed: () {
                              //
                              //
                              //     }
                              //
                              //
                              // ),

                            ],
                          ),
                          SizedBox(height: 10,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              'Choose Department',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.all(15.0),
                  //   child: TextFormField(
                  //     decoration:const InputDecoration(
                  //         hintText: 'Search Doctor',
                  //         filled: true, fillColor: Colors.white,
                  //         suffixIcon: Icon(Icons.search),
                  //         border: OutlineInputBorder(
                  //             borderSide: BorderSide()
                  //
                  //         )
                  //     ),
                  //   ),
                  // ),
                  SizedBox(height: 10,),
                  // Padding(
                  //   padding: const EdgeInsets.only (left: 8.0),
                  //   child: const Text(
                  //     'Doctors',
                  //     style: TextStyle(color: Color(0xffEEE9F2), fontSize: 24, fontWeight: FontWeight.bold),
                  //   ),
                  // ),
                  Container(
                     height:700 ,
                    child: FutureBuilder(
                        future: getDept(),
                        builder: (context,snapshot) {
                          if (snapshot.hasData) {
                            return ListView.builder(
                              itemCount: snapshot.data.length,
                              itemBuilder: (context,index){
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: InkWell(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>DoctorAddPage(
                                        hID: widget.hID,
                                        dID: snapshot.data[index]['id'],
                                      )));
                                    },
                                    child: Container(
                                      width: 390,
                                      height: 90,
                                      color: Colors.white,
                                      // padding: EdgeInsets.only(left:8),
                                      child: Row(
                                        children: [
                                          // Container(
                                          //   height: 90,
                                          //   width: 96,
                                          //   color: Colors.grey,
                                          //   child: Image(image: NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
                                          //     fit: BoxFit.cover,
                                          //   ),
                                          // ),
                                          Expanded(
                                            child: Container(

                                              color: Colors.white,
                                              padding: EdgeInsets.only(left: 50),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(snapshot.data![index]['deptName'],
                                                    style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                                  SizedBox(height: 10,),
                                                  // Text(snapshot.data![index]['deptName'],
                                                  //   style: TextStyle(color: Color(0xff000000), fontSize: 16,),),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],

                                      ),
                                    ),
                                  ),
                                );
                              },

                            );
                          }
                          else{
                            return Center(child: Text('No Departments Found...'));
                          };
                        }

                    ),
                  ),
                ],
              ),
            )
        ),
      ),
    );
  }
}


