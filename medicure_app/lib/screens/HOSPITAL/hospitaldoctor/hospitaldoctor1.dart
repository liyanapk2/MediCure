import 'package:flutter/material.dart';


class HospitalDoctordetailPage extends StatefulWidget {
   HospitalDoctordetailPage({Key? key,
   required this.name,
   required this.quali,
   required this.spcl,

   required this.phone,
   required this.hID,
   required this.dID,
   }) : super(key: key);
var name,quali,spcl,phone;
var hID,dID;
  @override
  State<HospitalDoctordetailPage> createState() => _HospitalDoctordetailPageState();
}

class _HospitalDoctordetailPageState extends State<HospitalDoctordetailPage> {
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
                  Color(0xffb08787),
                  Color(0xff65403f),
                  Color(0xff3f1a19),
                ],
              ),
            ),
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
                              Icon(Icons.arrow_back_rounded, size: 40, color: Colors.white,),
                              SizedBox(width: 300,),

                              Icon(Icons.notifications, size: 30, color: Colors.white,),

                            ],
                          ),
                          SizedBox(height: 5,),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Doctor',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          ),

                        ],

                      )
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 70, top: 40),
                    child: Container(
                      width: 250,
                      height: 230,
                      color: Colors.white,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 75, top: 20),
                            child: Row(
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  color: Colors.black,
                                  child: Image(image: AssetImage("assets/images/doctor.jpg"),
                                    fit: BoxFit.cover,),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 30, bottom: 60),
                                  child: Icon(Icons.edit, size: 30,),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20,),
                          Text('Dr. Aysha',style: TextStyle(color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),),
                          SizedBox(height: 5,),
                          Text('Cardiology',style: TextStyle(color: Colors.black, fontSize: 22,),),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 30),
                    child: Container(
                      width: 180,
                      height: 45,
                      color: Color(0xffC90C0F),
                      child: Center(
                        child: Text('Emergency',
                        style: TextStyle(color: Colors.white, fontSize: 30),),
                      ),
                    ),

                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 40),
                    child: Text('Booking',
                      style: TextStyle(color: Colors.white, fontSize: 30),),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top:20),
                    child: Row(
                      children: [
                        Container(
                          width: 120,
                          height: 40,
                          color: Colors.white,
                          child: Center(
                            child: Text('Add'
                                ,style: TextStyle(color: Colors.black, fontSize: 27), ),
                          ),
                        ),
                        SizedBox(width: 30,),
                        Container(
                          width: 120,
                          height: 40,
                          color: Colors.white,
                          child: Center(
                            child: Text('Declined'
                                ,style: TextStyle(color: Colors.black, fontSize: 26), ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 40),
                    child: Text('Online Consultation',
                      style: TextStyle(color: Colors.white, fontSize: 30),),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top:20),
                    child: Row(
                      children: [
                        Container(
                          width: 120,
                          height: 40,
                          color: Colors.white,
                          child: Center(
                            child: Text('Add'
                              ,style: TextStyle(color: Colors.black, fontSize: 27), ),
                          ),
                        ),
                        SizedBox(width: 30,),
                        Container(
                          width: 120,
                          height: 40,
                          color: Colors.white,
                          child: Center(
                            child: Text('Declined'
                              ,style: TextStyle(color: Colors.black, fontSize: 26), ),
                          ),
                        ),

                      ],
                    ),
                  ),
                ],
            )
        ),
                  bottomSheet:BottomSheet(
                   onClosing: () {  },
                   builder: (BuildContext context) {
                     return Container(
                     width: 500,
                     height: 500,
                       decoration: BoxDecoration(
                           color: Color(0xff9594AE),
                           borderRadius: BorderRadius.only(
                               topLeft: Radius.circular(180),
                               topRight: Radius.circular(180))),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 30.0),
        child: Icon(Icons.arrow_back, size: 30,),
      ),
    Text('Confirmed Bookings',
    style: TextStyle(fontSize: 20,),),
    Container(
    width: 500,
    height: 0,
    color: Colors.white,
    child: ListView.builder(
    itemCount: 6,
    itemBuilder: (context,index){
    return Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Container(
    width: 390,
    height: 70,
    color: Colors.white,
    // padding: EdgeInsets.only(left:8),
    child: Row(
    children: [
    Expanded(
    child: Container(
    color: Colors.white,
    padding: EdgeInsets.only(left: 50),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text('Fathima',
    style: TextStyle(color: Color(0xff000000), fontSize: 30, fontWeight: FontWeight.bold),),
    Text('Department',
    style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
    ],
    ),
    ),
    ),
    ],

    ),
    ),
    );
    },

    ),
    ),

    ],
    ),



              );
             }
                  ));
  }
}


