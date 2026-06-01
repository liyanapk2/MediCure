import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medicure_app/connect/connect.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalprofile/hospitalprfl2.dart';
import 'package:http/http.dart'as http;
import 'dart:io';

class  hospitalprofilepage extends StatefulWidget {
  var hsptlloginID;

   hospitalprofilepage({Key? key,
     required this.hsptlloginID,


   }) : super(key: key);

  @override
  State<hospitalprofilepage> createState() => _hospitalprofilepageState();
}
// class  hospitalprofilepage extends StatefulWidget {
//   var hsptlloginID;
//   var name;
//   var email;
//   var phone;
//   var pin;
//   var place;
//   var image;
//    hospitalprofilepage({Key? key,
//      required this.hsptlloginID,
//      required this.name,
//      required this.email,
//      required this.phone,
//      required this.pin,
//      required this.place,
//      required this.image,
//
//    }) : super(key: key);
//
//   @override
//   State<hospitalprofilepage> createState() => _hospitalprofilepageState();
// }

class _hospitalprofilepageState extends State<hospitalprofilepage> {

var hsptlID;
var resultList=[];
  Future<dynamic> getData() async {
    var data={
      'hsptlloginID':widget.hsptlloginID
    };
    var response= await post(Uri.parse('${Con.url}/getProfileDataHsptl.php'),body: data);
    print("profile data inside edit form");
    print(response.statusCode);
    print(response.body);
     NameCtrlr.text=jsonDecode(response.body)[0]['name'];
    emailCtrlr.text=jsonDecode(response.body)[0]['email'];
    phoneCtrlr.text=jsonDecode(response.body)[0]['phone'];
    placeCtrlr.text=jsonDecode(response.body)[0]['place'];
    pinCtrlr.text=jsonDecode(response.body)[0]['pin'];
   // print(hsptlImage);
    resultList=jsonDecode(response.body);
    print(resultList);
    return jsonDecode(response.body);
  }
  @override
  void initState(){
    super.initState();
    print('length is resultlist ${resultList.length > 0}');
    hsptlID=widget.hsptlloginID;
    print(hsptlID);
    //
    // NameCtrlr.text=resultList[0]['pin'];
    //
    //   emailCtrlr.text=resultList[0]['email'];
    //   phoneCtrlr.text=resultList[0]['phone'];
    //   placeCtrlr.text=resultList[0]['place'];
    //  pinCtrlr.text=resultList[0]['pin'];
    getData();
    setState(() {

    });
  }


  String?gender;
  var NameCtrlr=TextEditingController();
  var placeCtrlr=TextEditingController();
  var pinCtrlr=TextEditingController();
  var phoneCtrlr=TextEditingController();
  var emailCtrlr=TextEditingController();
  // void initState(){
  //   super.initState();
  //  //  print('HospitalID inside edit profile form : ${widget.hsptlloginID}');
  //  //  print('name inside edit profile form : ${widget.name}');
  //  //  print('phone inside edit profile form : ${widget.phone}');
  //  //  print('pin inside edit profile form : ${widget.pin}');
  //  //  NameCtrlr.text=widget.name;
  //  //  emailCtrlr.text=widget.email;
  //  //  phoneCtrlr.text=widget.phone;
  //  //  placeCtrlr.text=widget.place;
  //  // pinCtrlr.text=widget.pin.toString();
  //
  //   setState(() {
  //
  //   });
  //
  //
  // }
  File? _image;
  final picker = ImagePicker();
  Future choiceImage() async {
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      _image = File(pickedImage!.path);
    });
  }

  Future upload(File imageFile) async {
    print(widget.hsptlloginID);


    //   print(category);

    //var stream = http.ByteStream(DelegatingStream.typed(imageFile.openRead()));
    //var length = await imageFile.length();
    var uri = Uri.parse("${Con.url}editHsptlProfileData.php");

    var request = http.MultipartRequest("POST", uri);
    // request.fields['bookName'] = name.text;
    request.fields['name'] = NameCtrlr.text;
    request.fields['email'] = emailCtrlr.text;
    request.fields['phone'] = phoneCtrlr.text;
    request.fields['place'] = placeCtrlr.text;
    request.fields['pin'] =pinCtrlr.text;
    request.fields['hsptlloginID'] =widget.hsptlloginID;


    var pic = await http.MultipartFile.fromPath("image", imageFile.path);
    //var pic = http.MultipartFile("image",stream,length,filename: basename(imageFile.path));

    request.files.add(pic);
    var response = await request.send();

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Profile Edited Successfully')));
      print("image uploaded");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to edit Profile ')));

      print("uploaded failed");
    }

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
          child: FutureBuilder(
            future: getData(),
            builder: (context, snapshot) {
              if(snapshot.hasError)print(snapshot.error);

              return (snapshot.hasData && snapshot.data.length!=0)?SingleChildScrollView(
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
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => hospitalprofile2(
                                      // name:NameCtrlr.text,
                                      // place:placeCtrlr.text,
                                      // pin:pinCtrlr.text,
                                      // phone:phoneCtrlr.text,
                                      // email:emailCtrlr.text,
                                      hsptlloginID:widget.hsptlloginID ,
                                    )),
                                  );
                                },
                              )

                            ],
                          ),
                          SizedBox(height: 30,),
                          Text(
                            'Profile',
                            style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),)

                        ],
                      ),

                    ),
                    SizedBox(height: 28,),
                    Container(
                      width: 390,
                      height: MediaQuery.of(context).size.height*0.75,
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
                                SizedBox(height: 10,),
                                Container(
                                  height: 200,
                                  width: 350,

                                  child:resultList[0]['image']==""? _image==null?Icon(Icons.camera_alt,size: 150,):
                                  Image.file(_image!,fit: BoxFit.cover,):Image(image:

                                  NetworkImage('${Con.url}hospital/${resultList[0]['image']}'),fit: BoxFit.fill,)

                                ),
                                Visibility(
                                  visible: _image==null?true:false,

                                  child: IconButton(
                                    onPressed:(){
                                      choiceImage();
                                      // setState(() {
                                      //
                                      // });


                                    },
                                    icon:Icon(Icons.camera_alt_outlined, size: 30,color:  Color(0xff3f1a19),),

                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: NameCtrlr,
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

                                Expanded(
                                  child: TextFormField(
                                    controller: placeCtrlr,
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
                                      controller: pinCtrlr,
                                        keyboardType: TextInputType.number,
                                        style:
                                        TextStyle(height: 0.2,),
                                        decoration: InputDecoration(
                                            filled: true,fillColor: Colors.white,
                                            label: Text('Pin-code'),
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(15),
                                            )
                                        )
                                    )
                                ),
                              ],
                            ),
                            SizedBox(height: 10,),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: phoneCtrlr,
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

                                Expanded(
                                  child: TextFormField(
                                    controller: emailCtrlr,
                                    keyboardType: TextInputType.emailAddress,
                                    style: TextStyle(height: 0.2,),
                                    decoration: InputDecoration(
                                        filled: true, fillColor: Colors.white,
                                        label: Text('E-mail'),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(15),

                                        )
                                    ),
                                  ),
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
                                          setState(() {
                                            if(_image!=null) {

                                              upload(_image!);
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Select Image')));

                                              Navigator.pop(context);
                                            }
                                            else
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Select Image')));

                                          });


                                          // Navigator.push(context, MaterialPageRoute(builder: (context)=>
                                          //     hospitalprofile2(
                                          //       // name:NameCtrlr.text,
                                          //       // place:placeCtrlr.text,
                                          //       // pin:pinCtrlr.text,
                                          //       // phone:phoneCtrlr.text,
                                          //       // email:emailCtrlr.text,
                                          //       hsptlloginID: widget.hsptlloginID ,
                                          //     )));
    },
                                        child: Text(
                                          'submit',
                                          style: TextStyle(color: Color(0xffFFFFFF), fontSize: 25,
                                              fontWeight: FontWeight.bold),),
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
              )
                  : Center(child: Text('Nothing to show'),);
            }
          ),


        ) );
  }
}