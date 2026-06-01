// import 'package:flutter/material.dart';
//
// class RegisterPage extends StatefulWidget {
//   const RegisterPage({Key? key}) : super(key: key);
//
//   @override
//   State<RegisterPage> createState() => _RegisterPageState();
// }
//
// class _RegisterPageState extends State<RegisterPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Container(
//       width: double.infinity,
//       height: double.infinity,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topRight,
//           end: Alignment.bottomLeft,
//           colors: [
//             Colors.white,
//             Color(0xff8cabde),
//             Color(0xff113f8a),
//             Color(0xff031b41),
//           ],
//         ),
//       ),
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             Text(
//               'M',
//               style: TextStyle(color: Color(0xff5E2626), fontSize: 200),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 50),
//               child: Text(
//                 'MediCure',
//                 style: TextStyle(color: Color(0xffFFFFFF), fontSize: 70),
//               ),
//             ),
//             SizedBox(
//               height: 30,
//             ),
//             Container(
//               height: 320,
//               decoration: BoxDecoration(
//                   color: Color(0xff9594AE),
//                   borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(180),
//                       topRight: Radius.circular(180))),
//               child: Column(
//                 children: [
//                   SizedBox(
//                     height: 30,
//                   ),
//                   Text('Login',
//                       style: TextStyle(color: Color(0xff5E2626), fontSize: 40, fontWeight: FontWeight.bold)),
//                   SizedBox(
//                     height: 15,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(15.0),
//                     child: Row(
//                       children: [
//                         Text('Email:         '),
//                         Expanded(
//                           child: TextFormField(
//                             keyboardType: TextInputType.emailAddress,
//                             decoration: InputDecoration(
//                                 filled: true, fillColor: Colors.white),
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                   SizedBox(
//                     height: 5,
//                   ),
//
//                   Padding(
//                     padding: const EdgeInsets.all(15.0),
//                     child: Row(
//                       children: [
//                         Text('Password: '),
//                         Expanded(
//                           child: TextFormField(
//                             keyboardType: TextInputType.visiblePassword,
//                             obscureText: true,
//                             decoration: InputDecoration(
//                                 filled: true, fillColor: Colors.white),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   // ElevatedButton(onPressed: (){}, child: Text('Submit')),
//                   Container(
//                       width: 200,
//                       height: 50,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color:  Color(0xff113f8a),
//                       ),
//                       child:Center(child: Text('submit',style: TextStyle(color: Colors.white,fontSize: 20),))
//
//                   ),
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     ));
//   }
// }
