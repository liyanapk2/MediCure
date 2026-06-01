import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/Online2.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/payment.dart';

class  OnlineRegistrationPage extends StatefulWidget {
  const OnlineRegistrationPage({Key? key}) : super(key: key);

  @override
  State<OnlineRegistrationPage> createState() => _OnlineRegistrationPageState();
}

class _OnlineRegistrationPageState extends State<OnlineRegistrationPage> {
  String?gender;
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
              children: [
                Container(
                    width: 430,
                    height: 137,
                    decoration: const BoxDecoration(
                        color: Color(0xffC8C8D3),
                        borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(70))),
                    padding: EdgeInsets.only(top: 20, left: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back_sharp, size: 40,),
                          onPressed: () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(builder: (context) => OnlinePage2()),
                            // );
                          },
                        ),
                        SizedBox(height: 30,),
                        Text(
                          'Online Registration',
                          style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),)

                      ],
                    )

                ),
                SizedBox(height: 15,),
                Text('Fill your details.',
                  style: TextStyle(color: Color(0xff000000),fontSize: 20, fontWeight: FontWeight.bold),),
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
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                style: TextStyle(height: 0.2,),
                                keyboardType: TextInputType.name,
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    // hintText: 'Enter your name',
                                    label: Text('Name'),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [
                            Container(
                              width: 125,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'male',
                                groupValue: gender,
                                title: Text('Male'),


                              ),
                            ),
                            Container(
                              width: 145,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'female',
                                groupValue: gender,
                                title: Text('Female'),


                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Row(
                          children: [

                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.datetime,
                                style: TextStyle(height: 0.2,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('DD/MM/YYYY'),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),

                        Row(
                          children: [

                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.text,
                                style: TextStyle(height: 0.2,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('Place Name'),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),

                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.phone,
                                style: TextStyle(height: 0.2,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('Phone Number'),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),

                        Row(
                          children: [
                            Text(''),

                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.number,
                                style: TextStyle(height: 0.2,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('Weight'),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10,),

                        Row(
                          children: [

                            Expanded(
                              child: TextFormField(
                                keyboardType: TextInputType.multiline,
                                style: TextStyle(height: 3,),
                                decoration: InputDecoration(
                                    filled: true, fillColor: Colors.white,
                                    label: Text('About you'),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),

                                    )
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(right: 250, top: 15),
                          child: Text('Select slot',
                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10, ),
                          child: Row(
                            children: [

                              Container(
                                width: 165,
                                child: RadioListTile(
                                  onChanged: (val){
                                    setState(() {
                                      gender=val;

                                    });
                                  },
                                  value: '',
                                  groupValue: gender,
                                  title: Text('6:00 P.M'),


                                ),
                              ),
                              Container(
                                width: 180,
                                child: RadioListTile(
                                  onChanged: (val){
                                    setState(() {
                                      gender=val;

                                    });
                                  },
                                  value: 'male',
                                  groupValue: gender,
                                  title: Text('6:30 P.M'),


                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              width: 165,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'male',
                                groupValue: gender,
                                title: Text('7:00 P.M'),


                              ),
                            ),
                            Container(
                              width: 180,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'male',
                                groupValue: gender,
                                title: Text('7:30 P.M'),


                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 0,),

                        Row(
                          children: [
                            Container(
                              width: 165,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'male',
                                groupValue: gender,
                                title: Text('8:00 P.M'),


                              ),
                            ),
                            Container(
                              width: 180,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'male',
                                groupValue: gender,
                                title: Text('8:30 P.M'),


                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 165,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'male',
                                groupValue: gender,
                                title: Text('9:00 P.M'),


                              ),
                            ),
                            Container(
                              width: 180,
                              child: RadioListTile(
                                onChanged: (val){
                                  setState(() {
                                    gender=val;

                                  });
                                },
                                value: 'male',
                                groupValue: gender,
                                title: Text('9:30 P.M'),


                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 30,),
                        Padding(
                          padding: const EdgeInsets.only(left: 100),
                          child: Row(
                            children: [
                              Container(
                                width: 130,
                                height: 40,
                                color: Color(0xff264370),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 24, top: 4),
                                  child: InkWell(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>PaymentPage()));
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

                      ],
                    ),
                  ),





                )


              ],
            ),
          ),

        )

    );
  }
}