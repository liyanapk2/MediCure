import 'dart:convert';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/DOCTOR/viewEmergencybyDoctor.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDept.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showDoctor.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalSchedule/showOnlineShift.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hsptlblood.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/ambulance.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/hospitalbooking.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitaldoctor/hospitaldoctorlist.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalprofile/hospitalprfl2.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalprofile/hospitalprofile1.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/online.dart';
import 'package:http/http.dart';

import '../USER/Blood/blood.dart';
import '../USER/Booking/bookiingHome.dart';
import '../USER/Emergency/done.dart';
import '../USER/Notification/notification.dart';
import '../auth/login.dart';

class DoctorHome extends StatefulWidget {
  var logID;
  DoctorHome({Key? key,required this.logID}) : super(key: key);

  @override
  State<DoctorHome> createState() => _DoctorHomeState();
}

class _DoctorHomeState extends State<DoctorHome> {
 var doc,dept,hosptl,qual;
 Future<void> _refresh() async {
   // Call your API or update your data source here
   setState(() {
     getData();
   });
 }
  Future<dynamic> getData() async {
    var data={
      'dr_id':widget.logID
    };
    var response= await post(Uri.parse('${Con.url}/getDoctorData.php'),body: data);
    print(response.body);
    if(jsonDecode(response.body)['result']=='success'){
      doc=jsonDecode(response.body)['doc'];
      dept=jsonDecode(response.body)['dept'];
      hosptl=jsonDecode(response.body)['hos'];
      qual=jsonDecode(response.body)['qual'];
      return jsonDecode(response.body);

    }else
      throw Exception('failed data');

  }
  //
  // Future<void> sendData() async {
  //   var data={
  //
  //     "name":NameCtrlr.text,
  //     "place":placeCtrlr.text,
  //     "pin":pinCtrlr.text,
  //     "phone":phoneCtrlr.text,
  //     "email":emailCtrlr.text,
  //   };
  //
  //   var response= await get(Uri.parse('${Con.url}/hsptledit.php'));
  //   print(response.body);
  // }
  @override
  void initState(){
    super.initState();
    print(widget.logID);
    print("Inside userHome ${widget.logID}");
    getData();
    setState(() {

    });
  }
  // List<String> popups = [
  //   'Schedule',
  //   'Help',
  //   'Logout'
  // ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // body: _pages[_selectedIndex],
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
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                children: [

                  ListTile(
                    leading: Icon(Icons.person_pin, size: 40, color: Colors.white,),
                  title: Text('Dr $doc',
                    style: TextStyle(color: Color(
                        0xffffffff), fontSize: 30, fontWeight: FontWeight.bold),),
                    subtitle: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$qual',
                          style: TextStyle(color: Color(
                              0xffffffff), fontSize: 15, fontWeight: FontWeight.bold),),

                        Text('$dept',
                          style: TextStyle(color: Color(
                              0xffffffff), fontSize: 15, fontWeight: FontWeight.bold),),

                        Text('$hosptl',
                          style: TextStyle(color: Color(
                              0xffffffff), fontSize: 15, fontWeight: FontWeight.bold),),
                        SizedBox(height: 30,),

                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                content: Text('Do you want to LogOut ?'),
                                actions: [
                                  TextButton(
                                      onPressed: () {
                                        Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => LoginPage()));
                                      },
                                      child: Text('Yes')),
                                  TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: Text('No')),
                                ],
                              );
                            });
                      },
                      icon: Icon(Icons.logout),
                    ),
                  ),
                  Center(
                    child: Container(
                      height: 200,
                      width: MediaQuery.of(context).size.width,
                      color: Colors.white,
                      child:CarouselSlider(
                        items: [
                          Image.network('https://www.rappler.com/tachyon/r3-assets/612F469A6EA84F6BAE882D2B94A4B421/img/7D452479199E4DCBB9F9A14F001B0EA0/shutterstock-young-doctor.jpg',fit: BoxFit.fill,),
                          Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS0vlbm5PNG2lowX7RPtNxkj_wP6t-JFgBfYg&usqp=CAU',fit: BoxFit.fill,),
                          Image.network('https://assets.ltkcontent.com/images/848489/Abbreviations-After-a-Doctor-s-Name_344343622a.jpg',fit: BoxFit.fill,),
                        ],
                        options: CarouselOptions(
                          height: 400.0,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          aspectRatio: 16/9,
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enableInfiniteScroll: true,
                          autoPlayAnimationDuration: Duration(milliseconds: 800),
                          viewportFraction: 1.0, // set to 1.0 for full width
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 5,),
                  Padding(
                    padding: const EdgeInsets.only(top: 115,left: 45),
                    child: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewEmergencyByDoctor(did: widget.logID)));
                      },
                      child: Container(
                        height: 80,
                        width: 250,
                        child:Image(
                          image: NetworkImage("https://barryustorage.blob.core.windows.net/article/top/31806___selected_1200.jpg?v=1/28/2020"),
                        ) ,
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),



                ],
              ),
            ),
          ),

        ),

      ),
    );
  }
}
