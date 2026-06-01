import 'package:flutter/material.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/addCampaign.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hospitalcampaign.dart';


class HospitalCampaingnFillEditPage extends StatefulWidget {
   HospitalCampaingnFillEditPage({Key? key,required this.hID}) : super(key: key);
var hID;
  @override
  State<HospitalCampaingnFillEditPage> createState() => _HospitalCampaingnFillEditPageState();
}

class _HospitalCampaingnFillEditPageState extends State<HospitalCampaingnFillEditPage> {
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
                    Color(0xffb08787),
                    Color(0xff65403f),
                    Color(0xff3f1a19),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        width: 500,
                        height: 137,
                        decoration: const BoxDecoration(
                            color: Color(0xff735353),
                            borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(70))),
                        padding: EdgeInsets.only(top: 25),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: Icon(Icons.arrow_back_rounded, size: 40,color: Colors.white,),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => HospitalCampaignPage(hID: widget.hID,)),
                                    );
                                  },
                                ),

                                // SizedBox(width: 310,),
                              ],
                            ),
                            SizedBox(height: 30,),
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                'Blood Donation',
                                style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                            )
                          ],
                        )
                    ),
                    SizedBox(height: 15,),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text('Campaign',
                        style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 30, top: 30),
                      child: Container(
                        width: 350,
                        height: 300,
                        color: Color(0xffEEE9F2),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15, top: 5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 280),
                                child: IconButton(
                                  icon: Icon(Icons.edit, size: 30,),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => AddCampaign(hID: widget.hID,)),
                                    );
                                  },
                                ),
                              ),
                              Text('   ABC Hospital',
                                style: TextStyle(color: Color(0xff000000), fontSize: 34, fontWeight: FontWeight.bold),),
                              SizedBox(height: 20,),
                              SizedBox(height: 5,),
                              Text('     Blood donation camp',
                                style: TextStyle(color: Color(0xff000000), fontSize: 20, fontWeight: FontWeight.bold),),
                              SizedBox(height: 10,),
                              Text('     place   :  place Name',
                                style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                              Text('     Time    :  9:00 A.M - 5:00 P.M',
                                style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                              Text('     Date     :  25-12-2023',
                                style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                              Text('     Age      :  18+',
                                style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                              Text('     weight :  50kg and above',
                                style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                              SizedBox(height: 8,),
                            ],
                          ),
                        ),
                      ),
                    ),






                  ],
                ),
              )
          )
      ),
    );
  }
}


