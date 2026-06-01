import 'package:flutter/material.dart';
import 'package:medicure_app/screens/USER/FirstPages/home.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/Online2.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/Onlinedone.dart';
import 'package:medicure_app/screens/USER/Online%20Consultation/onlinereg.dart';


class PaymentPage extends StatefulWidget {
  const PaymentPage({Key? key}) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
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
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(70))),
                      padding: EdgeInsets.only(top: 25, right: 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            icon: Icon(Icons.arrow_back_rounded, size: 40,),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => OnlineRegistrationPage()),
                              );
                            },
                          ),
                          SizedBox(height: 25,),
                          Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(
                              'Online Consultation',
                              style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                          ),
                        ],
                      )
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8, top: 10),
                    child: Text('Payment',
                      style: TextStyle(color: Colors.black, fontSize: 30, fontWeight: FontWeight.bold),),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, top: 10),
                    child: Text('Payment Method',
                      style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),),
                  ),
                  Container(
                    width: 400,
                      height: 70,
                    child: Row(
                      children: [
                        SizedBox(width: 15,),
                        Container(
                          width: 75,
                          height: 40,
                          color: Colors.red,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8, top: 2),
                            child: Text('Visa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),),
                          ),
                        ),
                        SizedBox(width: 20,),
                        Container(
                          width: 75,
                          height: 40,
                          color: Color(0xff1E0485),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8, top: 2),
                            child: Text('Visa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),),
                          ),
                        ),
                        SizedBox(width: 20,),
                        Container(
                          width: 75,
                          height: 40,
                          color: Color(0xff5E2626),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8, top: 2),
                            child: Text('Visa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),),
                          ),
                        ),
                        SizedBox(width: 20,),
                        Container(
                          width: 75,
                          height: 40,
                          color: Color(0xff146B12),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8, top: 2),
                            child: Text('Visa', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),),
                          ),
                        ),

                      ],
                    ),
                  ),
                  SizedBox(height: 20,),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text('Payment Details', style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold),),
                  ),
                  Column(
                    children: [
                      SizedBox(height: 20,),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 50),
                        child: TextFormField(
                            style: TextStyle(height: 0.2,),
                            keyboardType: TextInputType.name,
                            decoration: InputDecoration(
                                filled: true, fillColor: Colors.white,
                                // hintText: 'Enter your name',
                                label: Text('Name on card'),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),

                                )
                            ),
                          ),
                      ),
                      SizedBox(height: 20,),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 50),
                        child: TextFormField(
                            style: TextStyle(height: 0.2,),
                            keyboardType: TextInputType.name,
                            decoration: InputDecoration(
                                filled: true, fillColor: Colors.white,
                                // hintText: 'Enter your name',
                                label: Text('Card number'),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),

                                )
                            ),
                          ),
                      ),
                      SizedBox(height: 20,),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 230),
                        child: TextFormField(
                          style: TextStyle(height: 0.2,),
                          keyboardType: TextInputType.name,
                          decoration: InputDecoration(
                              filled: true, fillColor: Colors.white,
                              // hintText: 'Enter your name',
                              label: Text('Expiry date'),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),

                              )
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 230, top: 60),
                        child: InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>OnlineDonePage()));
                          },
                          child: Container(
                            width: 150,
                            height: 60,
                            color: Colors.white,
                            child: Center(child: Text('Rs.500', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),)),

                          ),
                        ),
                      )

                    ],
                  ),


                ],
              ),
            )
        )
    );
  }
}


