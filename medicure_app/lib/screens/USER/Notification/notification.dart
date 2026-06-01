import 'package:flutter/material.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
class Notificationpage extends StatefulWidget {
  const Notificationpage({Key? key}) : super(key: key);

  @override
  State<Notificationpage> createState() => _NotificationpageState();
}

class _NotificationpageState extends State<Notificationpage> {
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
                padding: EdgeInsets.only(top: 20,),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 0),
                      child:
                      IconButton(
                        icon: Icon(Icons.arrow_back_rounded,size: 40,),
                        onPressed: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(builder: (context) => UserHomePage()),
                          // );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 22, left: 10),
                      child: Text(
                          'Notification',
                        style: TextStyle(color: Color(0xff000000), fontSize: 32, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20),
                child: Text('New',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 0,),
              Container(
                height: 350,
                child: ListView.builder(
                  itemCount: 2,
                  itemBuilder: (index,context){
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: 390,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Colors.white
                         ),
                        padding: EdgeInsets.only(left: 10),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  SizedBox(height: 5,),
                                  Text('ABC Hospital has accepted your request and will reach you in 20 minutes..!!',
                                    style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                  SizedBox(height: 10,),
                                  Text('Stay Alert!!..',
                                    style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                    height:130,
                                    width: 30,
                                    child: Icon(Icons.close)),
                              ],
                            )
                          ],
                        ),
                      ),
                    );
                  },

                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text('12/12/2023',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 0,),
              Container(
                height: 350,
                child: ListView.builder(
                  itemCount: 3,
                  itemBuilder: (index,context){
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: 390,
                        height: 130,
                        decoration: BoxDecoration(
                            color: Colors.white
                        ),
                        padding: EdgeInsets.only(left: 10),
                        child: Column(
                          children: const [
                            SizedBox(height: 15,),
                            Text('ABC Hospital has accepted your request and will reach you in 20 minutes..!!',
                              style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                            SizedBox(height: 25,),
                            Text('Stay Alert!!..',
                              style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                          ],
                        ),
                      ),
                    );
                  },

                ),
              ),


      ]),
        ),


     ) );
  }
}
