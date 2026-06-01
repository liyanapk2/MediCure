import 'package:flutter/material.dart';

class OnlineActivePage extends StatefulWidget {
  const OnlineActivePage({Key? key}) : super(key: key);

  @override
  State<OnlineActivePage> createState() => _OnlineActivePageState();
}

class _OnlineActivePageState extends State<OnlineActivePage> {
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
            child: Stack(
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
                          'Online Consultation',
                          style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                      ),

                    ],
                  ),
                ),
                SizedBox(height: 20,),
                Positioned(
                  top: 150,
                  left: 120,
                  child: Text('ABC Hospital',
                    style: TextStyle(color: Color(0xff000000), fontSize: 30, fontWeight: FontWeight.bold),),
                ),
                SizedBox(height: 90,),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                      width: 400,
                      height: 400,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(200),
                            topLeft: Radius.circular(200)),
                      ),
                        child: Column(
                          children: [
                            SizedBox(height: 100,),
                            Text('Dr. Aysha',
                            style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                            Text('Cardiology',
                            style: TextStyle(color: Color(0xff000000), fontSize: 20)),
                            SizedBox(height: 15,),
                            Padding(
                              padding: const EdgeInsets.only(right: 140),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 30,),
                           Text('Selected slot',
                           style: TextStyle(color: Colors.black, fontSize: 28),),
                                  SizedBox(height: 10,),
                                  Text('7:30  P.M',
                           style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                                  SizedBox(height: 25,),
                                  Text('Link',
                                    style: TextStyle(color: Color(0xff000000), fontSize: 28,),),
                                  SizedBox(height: 10,),
                                  Text('https://www.googlemeet.com/file/',
                                    style: TextStyle(color: Color(0xff3F12F2),fontSize: 16, fontWeight: FontWeight.bold),),
                                   ],
                              ),
                            )

                          ],
                        ),



                  ),
                    ),
                Positioned(
                  top: 210,
                  left: 130,
                  child: Container(
                    width: 145,
                    height: 150,
                    color: Colors.grey,
                    child: Image(image: AssetImage("assets/images/doctor.jpg"),),
                  ),
                ),





              ],
            )

          ),
        );
  }
}
