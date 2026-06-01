

import 'dart:io';



import 'package:http/http.dart'as http;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/profile/prfile2.dart';

import '../../../connect/connect.dart';

class ProfilePage extends StatefulWidget {
  var userloginID;
  var name;
  var email;
  var phone;
  var dob;
  var gender;
  var place;
  var bloodgp;
  var image;

   ProfilePage({Key? key,required this.userloginID,required this.image,required this.name,required this.email,required this.phone,required this.gender,required this.bloodgp,required this.dob,required this.place}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  var nameCtr=TextEditingController();
  var emailCtr=TextEditingController();
  var phoneCtr=TextEditingController();
  //var bgrpCtr=TextEditingController();
  var dobCtr=TextEditingController();
  var placeCtr=TextEditingController();
  List group=['A+','O+','B+','AB+','A-','O-','B-','AB-'];
var gender;
var selected_grp;
var notSelected;
@override
void initState(){
  super.initState();
  print('userID inside edit profile form : ${widget.userloginID}');
  nameCtr.text=widget.name;
  emailCtr.text=widget.email;
  phoneCtr.text=widget.phone;
  placeCtr.text=widget.place;
  selected_grp=widget.bloodgp;
  dobCtr.text=widget.dob;
  gender=widget.gender;

  setState(() {

  });


}
  File? _image;
  final picker = ImagePicker();
  Future choiceImage() async {
    final pickedImage = await picker.pickImage(source: ImageSource.gallery);
    setState(() {
      _image = File(pickedImage!.path);
    });
  }

  Future upload(File imageFile) async {
    print(widget.userloginID);


    //   print(category);

    //var stream = http.ByteStream(DelegatingStream.typed(imageFile.openRead()));
    //var length = await imageFile.length();
    var uri = Uri.parse("${Con.url}editProfileData.php");

    var request = http.MultipartRequest("POST", uri);
    // request.fields['bookName'] = name.text;
    request.fields['name'] = nameCtr.text;
    request.fields['email'] = emailCtr.text;
    request.fields['phone'] = phoneCtr.text;
    request.fields['place'] = placeCtr.text;
    request.fields['dob'] = dobCtr.text;
    request.fields['bloodgp'] = selected_grp;
    request.fields['gender'] =gender;
   request.fields['userloginID'] =widget.userloginID;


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
          child: Stack(alignment: Alignment.center, children: <Widget>[
// background image and bottom contents
            Positioned(
              top: 0,
              child: Container(
                width: 430,
                height: 137,
                decoration: const BoxDecoration(
                    color: Color(0xffC8C8D3),
                    borderRadius:
                        BorderRadius.only(bottomRight: Radius.circular(70))),
                padding: EdgeInsets.only(top: 20, right: 200),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_rounded, size: 40),
                        onPressed: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(builder: (context) => Profile1Page()),
                          // );
                        },
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          'Edit Profile',
                          style: TextStyle(
                              color: Color(0xff000000),
                              fontSize: 28,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 35,
            ),
            Positioned(
              top: 230,
              child: Container(
                width: 356,
                height: 570,
// child: ListView.builder(
// itemBuilder: (index,context) {
//  return Padding(
//     padding: const Ed }geInsets.only(left: 21, top: 158, bottom: 682),);

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0xffC3C3E3),
                ),
                padding: EdgeInsets.only(bottom: 45,left: 20,right: 20),
                child: ListView(
                  children: <Widget>[
                    SizedBox(
                      height: 60,
                    ),
                    TextFormField(
                      controller: nameCtr,
                      keyboardType: TextInputType.name,
                      decoration: const InputDecoration(
                        icon: const Icon(Icons.person),
// hintText: 'Enter your name',
                        labelText: 'Name',
                      ),
                    ),TextFormField(
                      controller: placeCtr,
                      keyboardType: TextInputType.name,
                      decoration: const InputDecoration(
                        icon: const Icon(Icons.person),
// hintText: 'Enter your name',
                        labelText: 'Place',
                      ),
                    ),
                    TextFormField(
                      controller: phoneCtr,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        icon: const Icon(Icons.phone),
// hintText: 'Enter your phone number',
                        labelText: 'Phone',
                      ),
                    ),
                    DropdownButtonFormField(
                      value: widget.bloodgp==''?notSelected:selected_grp,
                        decoration: InputDecoration(
                          icon: Icon(Icons.bloodtype),
                          labelText: 'Blood Group'
                        ),
                        items: group.map((e) => DropdownMenuItem(child: Text(e),value: e,)).toList(),
                        onChanged: (val){
                          setState(() {
                            selected_grp=val;
                          });
                        }
                    ),

                    Row(
                        children: [
                          Expanded(
                              child: TextFormField(

                                controller: dobCtr,
                                keyboardType: TextInputType.datetime,
                                style: TextStyle(
                                  height: 2,
                                ),
                                // decoration: InputDecoration(
                                //     filled: true,
                                //     fillColor: Colors.white,
                                //     label: Text('DD/MM/YYYY'),
                                //     border: OutlineInputBorder(
                                //       borderRadius: BorderRadius.circular(15),
                                //     )),
                                //
                                //editing controller of this TextField
                                decoration: InputDecoration(

                                   icon: Icon(Icons.date_range_sharp),
                                    //icon of text field
                                    labelText: "YYYY/MM/DD" //label text of field
                                ),
                                readOnly: true,
                                //set it true, so that user will not able to edit text
                                onTap: () async {
                                  DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      //firstDate: DateTime.now().subtract(Duration(days: 0)),
                                      firstDate: DateTime(1980),
                                      //DateTime.now() - not to allow to choose before today.
                                      lastDate: DateTime(2100)
                                  );

                                  if (pickedDate != null) {
                                    print(
                                        pickedDate); //pickedDate output format => 2021-03-10 00:00:00.000
                                    String formattedDate =
                                    DateFormat('yyyy-MM-dd').format(pickedDate);
                                    print(
                                        formattedDate); //formatted date output using intl package =>  2021-03-16
                                    setState(() {
                                      dobCtr.text =
                                          formattedDate; //set output date to TextField value.
                                    });
                                  } else {}
                                },
                              )
                          ),
                        ]
                    ),
                    TextFormField(
                      controller: emailCtr,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        icon: const Icon(Icons.email),
// hintText: 'Enter your email id',
                        labelText: 'Email',
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile(
                            title: Text('Male'),
                              value: 'male',
                              groupValue: gender,
                              onChanged: (val){
                                setState(() {
                                  gender=val;
                                });
                              }),
                        ),
                        Expanded(
                          child: RadioListTile(
                              title: Text('Female'),
                              value: 'female',
                              groupValue: gender,
                              onChanged: (val){
                                setState(() {
                                  gender=val;
                                });
                              }),
                        )

                      ],
                    ),
//                     TextFormField(
//                       controller: ,
//                       keyboardType: TextInputType.text,
//                       decoration: const InputDecoration(
//                         icon: const Icon(Icons.man),
// // hintText: 'Enter your Gender',
//                         labelText: 'Gender',
//                       ),
//                     ),
// new Container(
//     padding: const EdgeInsets.only(left: 150.0, top: 40.0),
//       child: const Text('Submit'),
//     ),

                    Align(
                      alignment: AlignmentDirectional.bottomEnd,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            upload(_image!);

                          });
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Profile1Page(
                            userloginID: widget.userloginID,

                            email:widget.email ,
                            name:nameCtr.text,
                            place:placeCtr.text ,
                            phone:phoneCtr.text ,
                            dob: dobCtr.text,
                            gender:gender ,
                            bloodgp:selected_grp ,
                          )),);

                        },
                        child: Text('Submit'),
                      ),
                    )
                  ],
                ),
              ),
            ), // Profile image
            Positioned(
              top: 130.0, // (background container size) - (circle height / 2)
              child: ClipOval(
                child: Container(
                  height: 170,
                  width: 170,
                  color: widget.image==""?_image==null?Colors.blue:Colors.transparent:Colors.transparent,
                 
                  child: widget.image==""?_image == null
                      ? Icon(
                    Icons.person,
                    size: 70,
                  ):Image.file(_image!,fit: BoxFit.cover,):Image.network('${Con.url}user/${widget.image}',fit: BoxFit.cover,),
                ),
              ),
            ),
            Positioned(
              top: 260,
              right: 145,
              child: Visibility(
                visible: _image==null?true:false,

                child: IconButton(
                  onPressed:(){
                    setState(() {
                      choiceImage();
                    });


                  },
                  icon:Icon(Icons.camera_alt_outlined, size: 30,),

                  color: Colors.white,
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
