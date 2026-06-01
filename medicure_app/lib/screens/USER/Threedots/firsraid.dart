import 'package:flutter/material.dart';

import 'firstaid2.dart';

class FirstaidPage extends StatefulWidget {
  const FirstaidPage({Key? key}) : super(key: key);

  @override
  State<FirstaidPage> createState() => _FirstaidPageState();
}

class _FirstaidPageState extends State<FirstaidPage> {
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
                      borderRadius:
                          BorderRadius.only(bottomRight: Radius.circular(70))),
                  padding: EdgeInsets.only(top: 25, right: 140),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:const [
                      Icon(
                        Icons.arrow_back_rounded,
                        size: 40,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text(
                          'First Aid',
                          style: TextStyle(
                              color: Color(0xff000000),
                              fontSize: 28,
                              fontWeight: FontWeight.bold),
                        ),
                      )
                    ],
                  )),
         //     SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: TextFormField(
                  decoration:const InputDecoration(
                   filled: true, fillColor: Colors.white,
                    hintText: 'Text here',
                    suffixIcon: Icon(Icons.search),
                    enabledBorder: OutlineInputBorder(
                     // borderRadius: Radius.circular(15),
                        borderSide: BorderSide(
                            color: Colors.black,
                         width: 1.0
                        )

                    ),
                    focusedBorder: OutlineInputBorder(
                      // borderRadius: Radius.circular(15),
                        borderSide: BorderSide(

                            color: Colors.red,
                            width: 1.0
                        )

                    ),

                  ),
                ),
              ),
             Container(
               height: 800,
               child: ListView.builder(
                 itemCount: 6,
                 itemBuilder: (context,index){
                   return  Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Container(
                       width: double.infinity,
                       height: 170,
                       color: Colors.white,
                       child: Row(
                         children: [
                           Container(
                             height: 130,
                             width: 120,
                             color: Colors.grey,
                             child: Image(image: AssetImage("assets/images/burn.jpeg",),fit: BoxFit.cover,),
                           ),
                           Expanded(
                             child: Container(

                               color: Colors.white,
                               padding: EdgeInsets.only(left: 30),
                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.start,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Text('BURN',
                                     style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                                   SizedBox(height: 10,),
                                   Text('1.Cool the burn under cold running water for at least 15 minutes.',
                                     style: TextStyle(color: Color(0xff000000), fontSize: 16,),),
                                   SizedBox(height: 5,),
                                   Text(' 2.Loosely cover the burn with cling film or a clean plastic bag.',
                                     style: TextStyle(color: Color(0xff000000), fontSize: 16,),
                                   ),
                                   SizedBox(height: 10,),
                                 //  padding: const EdgeInsets.only(left: 175),

                                   Padding(
                                     padding: const EdgeInsets.only(left: 100),
                                     child: InkWell(
                                       onTap: (){
                                         Navigator.push(context, MaterialPageRoute(builder: (context)=>FirstaidOpeningPage()));

                                       },
                                       child: Text('See More.',
                                         style: TextStyle(color: Color(0xff300AC9), fontSize: 16,),),
                                     ),
                                   ),
                                 ],
                               ),
                             ),
                           ),
                         ],

                       ),
                     ),
                   );
                 },

               ),
             )
             // SizedBox(height: 30,),

            ],
          ),
        ),
      ),
    );
  }
}
