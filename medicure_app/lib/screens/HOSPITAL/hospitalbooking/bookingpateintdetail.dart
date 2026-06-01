import 'package:flutter/material.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalbooking/hospitalbooking.dart';


class BookingPatientPage extends StatefulWidget {
  const BookingPatientPage({Key? key}) : super(key: key);

  @override
  State<BookingPatientPage> createState() => _BookingPatientPageState();
}

class _BookingPatientPageState extends State<BookingPatientPage> {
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
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      width: 500,
                      height: 137,
                      decoration: const BoxDecoration(
                          color: Color(0xff735353),
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(top: 25),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                icon: Icon(Icons.arrow_back_rounded, size: 40,color: Colors.white,),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => HospitalbookingPage()),
                                  );
                                },
                              ),

                            ],
                          ),
                          SizedBox(height: 30,),
                          Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text(
                              'Booking',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                          )
                        ],
                      )
                  ),
                  SizedBox(height: 15,),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Text('Patient Details',
                      style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 30, top: 30),
                    child: Container(
                      width: 350,
                      height: 420,
                      color: Color(0xffEEE9F2),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 15, top: 40),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Name            :  Fathima',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 8,),
                            Text('Age                :  27',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 8,),
                            Text('Gender          :  Female',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 8,),
                            Text('Phn no          :  828981632',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 8,),
                            Text('Department  :  Cardiology',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 8,),
                            Text('Doctor           :  Dr.Aysha',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),
                            SizedBox(height: 8,),
                            Text('Date               :  24-12-23',
                              style: TextStyle(color: Colors.black, fontSize: 28,),),


                            SizedBox(height: 8,),
                            Padding(
                              padding: const EdgeInsets.only(left: 180, top: 30),
                              child: Container(
                                width: 130,
                                height: 40,
                                color: Color(0xff5F2727),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 20, top: 5),
                                  child: Text('Confirm',
                                    style: TextStyle(color: Colors.white, fontSize: 26,),),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),






                ],
              ),
            )
        )
    );
  }
}


