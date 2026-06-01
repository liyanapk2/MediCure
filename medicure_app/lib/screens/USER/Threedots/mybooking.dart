import 'package:flutter/material.dart';

class MyBookingPage extends StatefulWidget {
  const MyBookingPage({Key? key}) : super(key: key);

  @override
  State<MyBookingPage> createState() => _MyBookingPageState();
}

class _MyBookingPageState extends State<MyBookingPage> {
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
          child: Column(
            children: [
              Container(
                width: 430,
                height: 137,
                decoration: const BoxDecoration(
                    color: Color(0xffC8C8D3),
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(70))),
                padding: EdgeInsets.only(top: 25, right: 140),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.arrow_back_rounded, size: 40,),
                    SizedBox(height: 30,),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        'My booking',
                        style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Container(
                width: 400,
                height: 235,
                color: Color(0xffEEE9F2),
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Booking',
                        style: TextStyle(color: Color(0xff000000), fontSize: 34, fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      Text('Date      : 31-12-2022',
                        style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                      Text('Time      : 12:00 P.M',
                        style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
          Text('Hospital : ABC hospital',
          style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
      Text('Doctor   : Aysha',
      style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.only(left: 230),
                        child: Container(
                          width: 140,
                          height:40,
                          color: Colors.white,

                          child: Padding(
                            padding: const EdgeInsets.only(left: 25, top: 2),
                            child: Text('Cancel',
                              style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                          ),

                        ),
                      )
                    ],
                  ),
                ),




              ),
              SizedBox(height: 10,),
              Container(
                width: 400,
                height: 270,
                color: Color(0xffEEE9F2),
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Online Consultation',
                        style: TextStyle(color: Color(0xff000000), fontSize: 34, fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      Text('Time      : 7:00 P.M',
                        style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                      Text('Hospital : ABC hospital',
                        style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                      Text('Doctor   : Aysha',
                        style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                      Text('Payment Status : Payed',
                        style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                      Row(
                        children: [
                          Text('Link  :',
                            style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                          Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Text('https://www.googlemeet.com/abc',
                              style: TextStyle(color: Color(0xff3603FF), fontSize: 19, ),),
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      Padding(
                        padding: const EdgeInsets.only(left: 230),
                        child: InkWell(
                          onTap: (){
                            _dialogBuilder(context);
                          },
                          child: Container(
                            width: 140,
                            height:40,
                            color: Colors.white,

                            child: Padding(
                              padding: const EdgeInsets.only(left: 25, top: 2),
                              child: Text('Cancel',
                                style: TextStyle(color: Color(0xff000000), fontSize: 27, ),),
                            ),


                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),) );
  }
  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          //  title: const Text('Basic dialog title'),
          content: Container(
            height: 50,
            child: Column(
                children: const[
                  Text('Are you sure you want to cancel your Booking?'),
                  ]
            ),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme
                    .of(context)
                    .textTheme
                    .labelLarge,
              ),
              child: const Text('yes'),
              onPressed: () {

              },
            ),

          ],
        );
      },
    );
  }
}
