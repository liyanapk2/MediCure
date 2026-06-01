import 'package:flutter/material.dart';

class FirstaidOpeningPage extends StatefulWidget {
  const FirstaidOpeningPage({Key? key}) : super(key: key);

  @override
  State<FirstaidOpeningPage> createState() => _FirstaidOpeningPageState();
}

class _FirstaidOpeningPageState extends State<FirstaidOpeningPage> {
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
                  SizedBox(height: 20,),
              Center(
                child:Column(
                  children: [
                    SizedBox(height: 20,),
                    Container(
                      width: 390,
                      height: MediaQuery.of(context).size.height*2,
                      color: Colors.white,
                      child: Column(
                        children: [
                          Text('BURN',
                            style: TextStyle(color: Color(0xff000000), fontSize: 40, fontWeight: FontWeight.bold),),
                          SizedBox(height: 15,),
                          Center(
                            child: Container(
                              width: 200,
                              height: 170,
                              color: Colors.grey,
                              child: Image(image: AssetImage("assets/images/burn.jpeg",),
                                fit: BoxFit.cover,),
                            ),
                          ),
                          SizedBox(height: 40,),
                          Text('                   Why is first aid for burns important?Immediate first aid can make a difference to the burn victim treatment. First aid can be effective for up to 3 hours after the burn. Proper first aid can reduce the size and ultimate depth of the burn injury. As with any first aid, it is important that you do not help unless you know it is safe.',
                            style: TextStyle(color: Color(0xff000000), fontSize: 26, fontWeight: FontWeight.bold),),
                          SizedBox(height: 5,),
                          Text('Loosely cover the burn with cling film or a clean plastic bag.',
                            style: TextStyle(color: Color(0xff000000), fontSize: 26,fontWeight: FontWeight.bold),
                          ),
                          Text('Cool the burn under cold running water for at least 15 minutes.',
                            style: TextStyle(color: Color(0xff000000), fontSize: 26,fontWeight: FontWeight.bold),),
                          SizedBox(height: 5,),
                          Text('Loosely cover the burn with cling film or a clean plastic bag.',
                            style: TextStyle(color: Color(0xff000000), fontSize: 26,fontWeight: FontWeight.bold),
                          ),
                          Text('Cool the burn under cold running water for at least 15 minutes.',
                            style: TextStyle(color: Color(0xff000000), fontSize: 26,fontWeight: FontWeight.bold),),
                          SizedBox(height: 5,),
                          Text('Loosely cover the burn with cling film or a clean plastic bag.',
                            style: TextStyle(color: Color(0xff000000), fontSize: 26,fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),


                  ],
                ),



              // SizedBox(height: 30,),

              )],
          ),
        ),
      ),
        // bottomSheet:BottomSheet(
        //   onClosing: () {  },
        //   builder: (BuildContext context) {
        //     return Container();
        //
        // },
        //
        // )
    );
  }
}

