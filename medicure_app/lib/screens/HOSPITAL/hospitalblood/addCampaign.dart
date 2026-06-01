import 'dart:convert';
import 'package:intl/intl.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hospitalcampaign.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hospitalcampaignnnnn.dart';

import '../../../connect/connect.dart';

class  AddCampaign extends StatefulWidget {
  var hID;
   AddCampaign({Key? key,required this.hID}) : super(key: key);

  @override
  State<AddCampaign> createState() => _AddCampaignState();
}

class _AddCampaignState extends State<AddCampaign> {
  String?gender;
  var place=TextEditingController();
  var date=TextEditingController();
  var desc=TextEditingController();
  var time=TextEditingController();
  var title=TextEditingController();
  TimeOfDay _selectedTime = TimeOfDay.now();
  DateTime _selectedDate = DateTime.now();
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      print(
          picked); //pickedDate output format => 2021-03-10 00:00:00.000
      String formattedTime =
      picked.format(context);
      print(
          formattedTime);
      setState(() {
        _selectedTime = picked;

        time.text=formattedTime;
      });
    }
  }
    Future<void> _selectDate(BuildContext context) async {
      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: _selectedDate,
        firstDate: DateTime(2023),
        lastDate: DateTime(2100),
      );
      if (picked != null && picked != _selectedDate) {
        print(
            picked); //pickedDate output format => 2021-03-10 00:00:00.000
        String formattedDate =
        DateFormat('yyyy-MM-dd').format(picked);
        print(
            formattedDate);
        setState(() {
        //  _selectedDate = picked;
          date.text=formattedDate;
        });
      }
    }
  Future<dynamic> add() async {
    var data={
      'hosptl_id':widget.hID,
     'place':place.text,
     'date':date.text,
     'time':time.text,
     'desc':desc.text,
     'title':title.text,
     // 'hName':name.text,
    };
    var response = await post(Uri.parse('${Con.url}/addCampaign.php'),body: data);
    print(response.body);

    if(response.statusCode==200){
      if(jsonDecode(response.body)['result']=='Success'){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('New Campaign added ..')));
        // Navigator.push(context, MaterialPageRoute(builder: (context)=>BloodPage()));
        Navigator.pop(context);
        return jsonDecode(response.body);

      }
      else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to add..')));
        Navigator.pop(context);
      }


    }

    else
      throw Exception('Failed to add Data');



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
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.arrow_back_sharp, size: 40,color: Color(0xffFFFFFF)),
                              onPressed: () {
                                // Navigator.push(
                                //   context,
                                //   MaterialPageRoute(builder: (context) => HospitalCampaignPage(hID: widget.hID,)),
                                // );
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 30,),
                        Text(
                          'Add Campaign',
                          style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),)

                      ],
                    ),

                  ),
                  // Padding(
                  //   padding: const EdgeInsets.only(top: 10, right: 180),
                  //   child: Text('Add Campaign',
                  //     style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                  // ),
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
                          Column(
                            children: [

                            ],
                          ),
                          SizedBox(height: 20,),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller:title,
                                  style: TextStyle(height: 0.2,),
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      // hintText: 'Enter your name',
                                      label: Text('Title'),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),

                                      )
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20,),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller:place,
                                  style: TextStyle(height: 0.2,),
                                  keyboardType: TextInputType.name,
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      // hintText: 'Enter your name',
                                      label: Text('Venue'),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),

                                      )
                                  ),
                                ),
                              ),
                            ],
                          ),


                          SizedBox(height: 20,),
                          Row(
                            children: [

                              Expanded(
                                child: TextFormField(
                                  controller: date,
                               //   keyboardType: TextInputType.text,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('DD/MM/YYYY'),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),

                                      )
                                  ),
                                  onTap: (){
                                    _selectDate(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20,),


                          Row(
                            children: [

                              Expanded(
                                child: TextFormField(
                                  controller:time,

                                //  keyboardType: TextInputType.datetime,
                                  style: TextStyle(height: 0.2,),
                                  decoration: InputDecoration(
                                      filled: true, fillColor: Colors.white,
                                      label: Text('Select Time'),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(15),

                                      )
                                  ),
                                  onTap: (){
                                    _selectTime(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20,),

                          Row(
                            children: [
                              Expanded(
                                  child: TextFormField(
                                    controller:desc,
                                      keyboardType: TextInputType.multiline,
                                      // style:
                                      // TextStyle(height: 8,),
                                      decoration: InputDecoration(
                                          filled: true,fillColor: Colors.white,
                                          label: Text('Add Description:'),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(15),
                                          )
                                      )
                                  )
                              ),
                            ],
                          ),
                          SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.only(left: 100),
                            child: Row(
                              children: [
                                Container(
                                  width: 130,
                                  height: 40,
                                  color: Color(0xff611313),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 24, top: 4),
                                    child: InkWell(
                                      onTap: (){
                                        if(place.text.isEmpty ||date.text.isEmpty ||time.text.isEmpty ||desc.text.isEmpty ){
                                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('All Fields Required..')));

                                        }
                                        else {
                                          add();
                                          Navigator.pop(context);


                                        }// Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalCampaingnFillEditPage(hID: widget.hID,)));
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

                          ,
                        ],
                      ),
                    ),
                  ),








                ],
              ),
            ),


          ) ),
    );
  }
}