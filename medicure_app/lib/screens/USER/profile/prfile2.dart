import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/profile/profileform.dart';

import '../../../connect/connect.dart';



class Profile1Page extends StatefulWidget {
  var name;
  var email;
  var phone;
  var dob;
  var gender;
  var place;
  var bloodgp;

  var userloginID;

   Profile1Page({Key? key,required this.name,required this.userloginID,required this.email,required this.phone,required this.gender,required this.bloodgp,required this.dob,required this.place}) : super(key: key);

  @override
  State<Profile1Page> createState() => _Profile1PageState();
}

class _Profile1PageState extends State<Profile1Page> {
  var userID;
  String? userImage;
  Future<dynamic> getData() async {
    var data={
      'userloginID':userID.toString()
    };
    var response= await post(Uri.parse('${Con.url}/getUserImage.php'),body: data);
    print("profile data");
    print(response.body);
userImage=jsonDecode(response.body)[0]['image'];
print(userImage);
    return jsonDecode(response.body);
  }
@override
void initState(){
    super.initState();
    userID=widget.userloginID;

    setState(() {
      getData();
    });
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
                    Color(0xff8cabde),
                    Color(0xff113f8a),
                    Color(0xff031b41),
                  ])),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: <Widget>[
              // background image and bottom contents
              Positioned(
                top: 0,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 137,
                  decoration: const BoxDecoration(
                      color: Color(0xffC8C8D3),
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(70))),
                  // padding: EdgeInsets.only(top: 20, right: 200),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10.0,left: 10),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          IconButton(
                            icon: Icon(Icons.arrow_back_rounded, size: 40,),
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(builder: (context) => UserHomePage()),
                              // );
                            },
                          ),
                          SizedBox(height: 10,),
                          Padding(
                            padding: const EdgeInsets.only(top: 5.0,left: 10),
                            child: Text(
                              'Profile',
                              style:
                              TextStyle(
                                  color: Color(0xff000000),
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ]),
                  ),
                ),
              ),
              // SizedBox(
              //   height: 50,),
              Padding(
                padding: const EdgeInsets.only(top: 90.0,left: 15,right: 15),
                child: Container(
                  width: 356,
                  height: 450,
                  // child: ListView.builder(
                  // itemBuilder: (index,context) {
                  //  return Padding(
                  //     padding: const Ed }geInsets.only(left: 21, top: 158, bottom: 682),);

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xffC3C3E3),
                  ),
                  padding: EdgeInsets.only(bottom: 45, right: 37),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 40,),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text(widget.name,style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), ),
                      ),
                      Text('+91 ${widget.phone}',style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                      SizedBox(height:30),
                      Padding(
                        padding: const EdgeInsets.only(left: 38.0),
                        child: Container(
                          height: 40,
                          //  width: MediaQuery.of(context).size.width,
                          decoration:const BoxDecoration(
                            // borderRadius: BorderRadius.circular(20),
                            color: Color(0xff9CA9BE),
                          ),
                          child: Center(child: widget.bloodgp==''?const Text('Blood group: Not Specified',
                            style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ): Text('Blood group: ${widget.bloodgp}',
                            style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          ),
                        ),
                      ),
                      SizedBox(height:20,),
                      Padding(
                        padding: const EdgeInsets.only(left: 38.0),
                        child: Container(
                          height: 40,
                          decoration:const BoxDecoration(
                            // borderRadius: BorderRadius.circular(20),
                            color: Color(0xff9CA9BE),
                          ),
                          child:  Center(child: Text('Date of birth: ${widget.dob}',
                            style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          ),
                        ),
                      ),
                      SizedBox(height:20,),
                      Padding(
                        padding: const EdgeInsets.only(left: 38.0),
                        child: Container(
                          height: 40,
                          // width: 310,
                          decoration: const BoxDecoration(
                            // borderRadius: BorderRadius.circular(20),
                            color: Color(0xff9CA9BE),
                          ),
                          child:  Center(child: Text('Email: ${widget.email}',
                            style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          ),
                        ),
                      ),
                      SizedBox(height:20,),
                      Padding(
                        padding: const EdgeInsets.only(left: 38.0),
                        child: Container(
                          height: 40,
                          // width: 310,
                          decoration: const BoxDecoration(
                            // borderRadius: BorderRadius.circular(20),
                            color: Color(0xff9CA9BE),
                          ),
                          child:  Center(child: Text('Gender: ${widget.gender}',
                            style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
               Positioned(
                top: 140.0, // (background container size) - (circle height / 2)
                child: ClipOval(
                  child: Container(
                   height: 170,
                    width: 170,
                    color: userImage==''?Colors.blue:Colors.transparent,
                    child: userImage==""?Icon(
                      Icons.person,
                      size: 70,
                    ):
                    Image(image:

                    NetworkImage('${Con.url}user/${userImage}'),fit: BoxFit.fill,),
                  ),
                ),
              ),
              // Positioned(
              //     top: 200,
              //     left: 250,
              //     child: Icon(Icons.edit)),
              // Positioned(
              //   right: 30,
              //   top: 200,// (background container size) - (circle height / 2)
              //       size: 30,
              //
              //     ),
              //   ),
              // ),
            ],
          ),
        ),

        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom:60.0,right: 20),
          child: FloatingActionButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfilePage(
                  userloginID: widget.userloginID,
image: userImage,
                  email:widget.email ,
                  name:widget.name,
                  place:widget.place ,
                  phone:widget.phone ,
                  dob:widget.dob ,
                  gender:widget.gender ,
                  bloodgp:widget.bloodgp ,
                )),);
                setState(() {

                });
              },
              child: Icon(Icons.edit)
          ),
        ),
      ),
    );
  }
}