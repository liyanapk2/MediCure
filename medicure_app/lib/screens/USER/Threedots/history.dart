import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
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
          child: Column(
            children: [
              Container(
                  width: 430,
                  height: 137,
                  decoration: const BoxDecoration(
                      color: Color(0xffC8C8D3),
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(70))),
                  padding: EdgeInsets.only(top: 25, right: 140),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Icon(Icons.arrow_back_rounded, size: 40,),
                  SizedBox(height: 30,),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Text(
                      'History',
                      style: TextStyle(color: Color(0xff000000), fontSize: 28, fontWeight: FontWeight.bold),),
                  ),
              ],
                  ),
          ),
              SizedBox(height: 20,),
              Container(
                width: 320,
                height: 300,
                child: Image(image: AssetImage("assets/images/sadd.png"),),
              ),
              Text('Oops...!',
              style: TextStyle(color: Color(0xff000000), fontSize: 30, fontWeight: FontWeight.bold
              ),),
              SizedBox(height: 10,),
              Text('Your have no History',
                style: TextStyle(color: Color(0xff000000), fontSize: 30, fontWeight: FontWeight.bold
                ),),
          ],
        ),) );
  }
}
