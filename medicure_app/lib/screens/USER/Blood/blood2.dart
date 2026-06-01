// import 'package:flutter/material.dart';
//
// import 'blood.dart';
//
//
// class CampaignPage extends StatefulWidget {
//   const CampaignPage({Key? key}) : super(key: key);
//
//   @override
//   State<CampaignPage> createState() => _CampaignPageState();
// }
//
// class _CampaignPageState extends State<CampaignPage> {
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
//                         padding: EdgeInsets.only(top: 25, right: 140),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Icon(Icons.arrow_back_rounded, size: 40,),
//                             SizedBox(height: 10,),
//                             Padding(
//                               padding: const EdgeInsets.only(left: 5),
//                               child: Text(
//                                 'Blood Donation',
//                                 style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
//                             )
//                           ],
//                         )
//                     ),
//                     SizedBox(height: 15,),
//                     Row(
//                       children: [
//                         InkWell(
//                           onTap: (){
//                             Navigator.push(context, MaterialPageRoute(builder: (context)=>BloodPage()));
//                           },
//                           child: Container(
//                             width: 205,
//                             height: 60,
//                             decoration: BoxDecoration(
//                                 color: Color(0xffFFFFFf)
//                             ),
//                             padding: EdgeInsets.only(left: 44, top: 10),
//                             child: Text('Donors',
//                               style: TextStyle(color: Color(0xff000000), fontSize: 32, fontWeight: FontWeight.bold),),
//                           ),
//                         ),
//                         SizedBox(width: 0,),
//                         Container(
//                           width: 205,
//                           height: 60,
//                           decoration: BoxDecoration(
//                               color: Color(0xff5A5570)
//                           ),
//                           padding: EdgeInsets.only(left: 31, top: 10),
//                           child: Text('Campaign',
//                             style: TextStyle(color: Color(0xffFFFFFF), fontSize: 32, fontWeight: FontWeight.bold),),
//                         ),
//                       ],
//                     ),
//
//
//                     SizedBox(height: 10,),
//                     Padding(
//                       padding: const EdgeInsets.only (left: 8.0),
//                     ),
//                     SingleChildScrollView(
//                       child: Container(
//                         height:700 ,
//                         child: ListView.builder(
//                           itemCount: 6,
//                           itemBuilder: (context,index){
//                             return Padding(
//                               padding: const EdgeInsets.only(bottom: 8.0),
//                               child: Container(
//                                 width: 390,
//                                 height: 250,
//                                 color: Colors.white,
//                                 // padding: EdgeInsets.only(left:8),
//                                 child: Row(
//                                   children: [
//                                     Expanded(
//                                       child: Container(
//
//                                         color: Colors.white,
//                                         padding: EdgeInsets.only(left: 20),
//                                         child: Column(
//                                           mainAxisAlignment: MainAxisAlignment.start,
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             Text('         ABC Hospital',
//                                               style: TextStyle(color: Color(0xff000000), fontSize: 34, fontWeight: FontWeight.bold),),
//                                             SizedBox(height: 5,),
//                                             Text('Blood donation camp',
//                                               style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
//                                             Text('place : place Name',
//                                               style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
//                                             Text('Time : 9:00 A.M - 5:00 P.M',
//                                               style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
//                                             Text('Date : 25-12-2023',
//                                               style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
//                                             Text('Age : 18+',
//                                               style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
//                                             Text('weight : 50kg and above',
//                                               style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//
//                                 ),
//                               ),
//                             );
//                           },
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
