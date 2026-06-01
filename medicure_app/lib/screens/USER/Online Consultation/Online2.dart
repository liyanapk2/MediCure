// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:medicure_app/connect/connect.dart';
// import 'package:medicure_app/screens/USER/Online%20Consultation/online.dart';
// import 'package:http/http.dart';
//
// import 'onlinereg.dart';
// class OnlinePage2 extends StatefulWidget {
//    OnlinePage2({Key? key,required this.hospitalIndex,required this.hospitalName}) : super(key: key);
//    var hospitalIndex;
//    var hospitalName;
//   @override
//   State<OnlinePage2> createState() => _OnlinePage2State();
// }
//
// class _OnlinePage2State extends State<OnlinePage2> {
//
//   Future<dynamic> getData() async {
//     var data={
//       'hosptl_id':widget.hospitalIndex.toString()
//     };
//     var response= await post(Uri.parse('${Con.url}/Drdeptlist.php'),body: data);
//     print(response.body);
//
//     return jsonDecode(response.body);
//   }
//   @override
//   void initState(){
//     super.initState();
//     print(widget.hospitalIndex);
//     getData();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//           body: Container(
//               width: double.infinity,
//               height: double.infinity,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topRight,
//                   end: Alignment.bottomLeft,
//                   colors: [
//                     Colors.white,
//                     Color(0xff8cabde),
//                     Color(0xff113f8a),
//                     Color(0xff031b41),
//                   ],
//                 ),
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                         width: 430,
//                         height: 137,
//                         decoration: const BoxDecoration(
//                             color: Color(0xffC8C8D3),
//                             borderRadius: BorderRadius.only(
//                                 bottomRight: Radius.circular(70))),
//                         padding: EdgeInsets.only(top: 10, right: 110),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             IconButton(
//                               icon: Icon(Icons.arrow_back_rounded, size: 40,),
//                               onPressed: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) => OnlinePage()),
//                                 );
//                               },
//                             ),
//                             SizedBox(height: 10,),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 5),
//                               child: Text(
//                                 'Online Consultation',
//                                 style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
//                             )
//                           ],
//                         )
//                     ),
//                     SizedBox(height: 10,),
//                     Center(
//                       child: Text(widget.hospitalName,
//                       style: TextStyle(color: Color(0xffFFFFFF), fontSize: 32, fontWeight: FontWeight.bold),),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(15.0),
//                       child: TextFormField(
//                         decoration:const InputDecoration(
//                           hintText: 'Search doctor',
//                           filled: true, fillColor: Colors.white,
//                             suffixIcon: Icon(Icons.search),
//                             border: OutlineInputBorder(
//                                 borderSide: BorderSide()
//
//                             )
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: 5,),
//                     Padding(
//                       padding: const EdgeInsets.only (left: 8.0),
//                       child: const Text(
//                         'Top consulted Doctors',
//                         style: TextStyle(color: Color(0xffEEE9F2), fontSize: 24, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     SizedBox(height: 10,),
//                     SingleChildScrollView(
//                       child: Container(
//                         height:700 ,
//                         child: FutureBuilder(
//                           future: getData(),
//                           builder: (context,snapshot){
//                             if(snapshot.hasData) {
//                               return ListView.builder(
//                                 itemCount: snapshot.data.length,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding: const EdgeInsets.only(bottom: 8.0, left: 15, right: 15),
//                                     child: Container(
//                                       width: 390,
//                                       height: 70,
//                                       color: Colors.white,
//                                       // padding: EdgeInsets.only(left:8),
//                                       child: Row(
//                                         children: [
//                                           Container(
//                                             height: 70,
//                                             width: 78,
//                                             color: Colors.grey,
//                                             child:snapshot.data[index]['img']==''?Container(
//                                               child: Icon(Icons.person,color: Colors.black38,size: 30,),
//                                             ): Image(image:  NetworkImage("${Con.url}user/${snapshot.data[index]['img']}"),
//                                               fit: BoxFit.cover,),
//                                           ),
//                                           Expanded(
//                                             child: InkWell(
//                                               onTap: () {
//                                                 Navigator.push(context,
//                                                     MaterialPageRoute(
//                                                         builder: (context) =>
//                                                             OnlineRegistrationPage()));
//                                               },
//                                               child: Container(
//
//                                                 color: Colors.white,
//                                                 padding: EdgeInsets.only(
//                                                     left: 40, top: 10),
//                                                 child: Column(
//                                                   mainAxisAlignment: MainAxisAlignment
//                                                       .start,
//                                                   crossAxisAlignment: CrossAxisAlignment
//                                                       .start,
//                                                   children: [
//                                                     Text(snapshot.data![index]['deptName'],
//                                                       style: TextStyle(
//                                                           color: Color(
//                                                               0xff000000),
//                                                           fontSize: 20,
//                                                           fontWeight: FontWeight
//                                                               .bold),),
//                                                     SizedBox(height: 5,),
//                                                     Text(snapshot
//                                                         .data![index]['drname'],
//                                                       style: TextStyle(
//                                                         color: Color(0xff000000),
//                                                         fontSize: 16,),),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//
//                                       ),
//                                     ),
//                                   );
//                                 },
//
//                               );
//
//                             }
//                             else{
//                               return Text('Could not load');
//                             };
//
//                             }
//
//                         ),
//                       ),
//                     ),
//
//
//
//
//                   ],
//                 ),
//               )
//           )
//       ),
//     );
//   }
// }
//
//
