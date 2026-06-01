import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalprofile/hospitalprofile1.dart';

import '../../../connect/connect.dart';

class  hospitalprofile2 extends StatefulWidget {

   hospitalprofile2
       ({Key? key, required this.hsptlloginID}) : super(key: key);

    var hsptlloginID;
  @override
  State<hospitalprofile2> createState() => _hospitalprofilepageState();
}

class _hospitalprofilepageState extends State<hospitalprofile2> {
  var name;
  var email;
  var phone;
  var pin;
  var place;
  var image;
  var hsptlID;
  String? hsptlImage;

  // Future<dynamic> getData() async {
  //   var data={
  //     'hsptlloginID':hsptlID.toString()
  //   };
  //   var response= await post(Uri.parse('${Con.url}/getHsptlImage.php'),body: data);
  //   print("profile data");
  //   print(response.body);
  //   hsptlImage=jsonDecode(response.body)[0]['image'];
  //   print(hsptlImage);
  //   return jsonDecode(response.body);
  // }
  Future<dynamic> getData() async {
    var data={
      'hsptlloginID':hsptlID.toString()
    };
    var response= await post(Uri.parse('${Con.url}/getProfileDataHsptl.php'),body: data);
    print("profile data");
    print(response.body);
  //  hsptlImage=jsonDecode(response.body)[0]['image'];
  //  print(hsptlImage);
    return jsonDecode(response.body);
  }
  @override
  void initState(){
    super.initState();
    hsptlID=widget.hsptlloginID;
    getData();
    setState(() {

    });
  }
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
                            icon: Icon(Icons.arrow_back_sharp, size: 40,color: Color(0xffFFFFFF),),
                            onPressed: () {
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                              // );
                            },
                          ),

                        ],
                      ),
                      SizedBox(height: 10,),
                      Padding(
                        padding: EdgeInsets.only( left: 10),
                        child: Text(
                          'Profile',
                          style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                      )

                    ],
                  ),

                ),
                SizedBox(height: 28,),
                FutureBuilder(
                  future: getData(),
                  builder: (context, snapshot) {
                    if(snapshot.hasError)print(snapshot.error);
                    if(snapshot.hasData && snapshot.data.length==0)
                      {
                        return Center(child: Text('Data not found'));
                      }
                    if(!snapshot.hasData){
                      return Center(child: CircularProgressIndicator(),);
                    }
                    return Container(
                      width: 350,
                      height: 550,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Color(0xffEEE9F2),
                      ),
                      padding: EdgeInsets.only( right: 20, left: 20,
                      ),
                      child: ListView.builder(
                        itemCount: snapshot.data.length,
                        itemBuilder: (context,index){
                           name=snapshot.data[index]['name'];
                           email=snapshot.data[index]['email'];
                           phone=snapshot.data[index]['phone'];
                           pin=snapshot.data[index]['pin'];
                           place=snapshot.data[index]['place'];
                           image=snapshot.data[index]['image'];

                          return Container(
                            width: 350,
                            height: 550,
                            child: Column(
                              children: [
                                ClipOval(
                                  child: Container(
                                    height: 150,
                                    width: 150,
                                    color: Color(0xff9CA9BE),
                                    child: snapshot.data![index]['image']==""?Icon(Icons.camera_alt,size: 100,):
                                    Image(image:

                                    NetworkImage('${Con.url}hospital/${snapshot.data![index]['image'].toString()}'),fit: BoxFit.fill,),

                                  ),
                                ),
                                SizedBox(height: 20,),

                                Text('${snapshot.data[index]['name']}',
                                  style: TextStyle(color: Color(0xff000000),fontSize: 32,fontWeight: FontWeight.bold),),
                                Text('${snapshot.data[index]['place']}',
                                  style: TextStyle(color: Color(0xff000000),fontSize: 22,fontWeight: FontWeight.bold),),
                                SizedBox(height: 35,),
                                Container(
                                  width: 300,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Color(0xff9CA9BE),
                                  ),
                                  child:


                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.phone),
                                      SizedBox(width: 20,),
                                      Text('${snapshot.data[index]['phone']}',
                                        style: TextStyle(color: Color(0xff000000),fontSize: 18,fontWeight: FontWeight.bold,),),
                                    ],
                                  ),

                                ),
                                SizedBox(height: 35,),
                                Container(
                                  width: 300,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Color(0xff9CA9BE),
                                  ),
                                  child:
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.email),
                                      SizedBox(width: 20,),
                                      Text('${snapshot.data[index]['email']}',
                                        style: TextStyle(color: Color(0xff000000),fontSize: 18,fontWeight: FontWeight.bold,),),
                                    ],
                                  ),


                                )
                              ],
                            ),
                          );
                        },

                      ),
                    );
                  }
                ),








              ],
            ),
          ),


        ),
        floatingActionButton: Padding(
    padding: const EdgeInsets.only(bottom:60.0,right: 20),
    child: FloatingActionButton(
      backgroundColor:    Color(0xff9CA9BE),
    onPressed: (){
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => hospitalprofilepage(
          hsptlloginID: widget.hsptlloginID,


        )),
     );
      setState(() {

      });
    //  Navigator.push(
     //    context,
     //    MaterialPageRoute(builder: (context) => hospitalprofilepage(
     //      hsptlloginID: widget.hsptlloginID,
     //      name:name ,
     //      phone: phone,
     //      place: place,
     //      email: email,
     //      pin: pin,
     //      image: image,
     //
     //    )),
     // );
     //  setState(() {
     //
     //  });
    },
    child: Icon(Icons.edit)
    ),
    ),

    );
  }
  }