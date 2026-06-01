import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/addCampaign.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalblood/hsptlblood.dart';
import 'package:medicure_app/screens/HOSPITAL/hospitalhome.dart';

import '../../../connect/connect.dart';
import '../../widgets/custLottie.dart';


class ViewCampaignByUser extends StatefulWidget {
  ViewCampaignByUser({Key? key}) : super(key: key);
  var hID;
  @override
  State<ViewCampaignByUser> createState() => _ViewCampaignByUserState();
}

class _ViewCampaignByUserState extends State<ViewCampaignByUser> {
  var flag=0;

  Future<dynamic> getData() async {
    var data={
      // 'hosptl_id':widget.hID,
      'date':DateTime.now().toString()
    };
    print(widget.hID);
    var response = await post(Uri.parse('${Con.url}/viewCampaignListByUser.php'),body: data);
    print(response.body);

    if(response.statusCode==200){
      if(jsonDecode(response.body)[0]['result']=='success'){
        flag=1;
        return jsonDecode(response.body);
      }else
        Center(child: Text('Nothing to show'),);

    }


    else
      throw Exception('Unable to load Data');


  }

  @override
  void initState(){
    super.initState();
    getData();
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
                        width: 430,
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
                              children: [
                                IconButton(
                                  icon: Icon(Icons.arrow_back_rounded, size: 40, color: Colors.white,),
                                  onPressed: () {
                                    Navigator.pop(context);
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(builder: (context) => HospitalHomePage()),
                                    // );
                                  },
                                ),
                                SizedBox(width: 280,),
                                IconButton(
                                  icon: Icon(Icons.add,size: 40,color: Colors.white,),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => AddCampaign(hID: widget.hID,)),
                                    );
                                  },
                                )


                              ],
                            ),
                            SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.only(left: 5),
                              child: Text(
                                'Blood Donation',
                                style: TextStyle(color: Color(0xffFFFFFF), fontSize: 28, fontWeight: FontWeight.bold),),
                            )
                          ],
                        )
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalBloodPage(hID: widget.hID,)));
                          },
                          child: Container(
                            width: 205,
                            height: 60,
                            decoration: BoxDecoration(
                                color: Color(0xffFFFFFf)
                            ),
                            padding: EdgeInsets.only(left: 44, top: 10),
                            child: Text('Donors',
                              style: TextStyle(color: Color(0xff000000), fontSize: 32, fontWeight: FontWeight.bold),),
                          ),
                        ),
                        SizedBox(width: 0,),
                        Expanded(
                          child: Container(
                            width: 205,
                            height: 60,
                            decoration: BoxDecoration(
                                color: Color(0xff5A5570)
                            ),
                            padding: EdgeInsets.only(left: 31, top: 10),
                            child: Text('Campaign',
                              style: TextStyle(color: Color(0xffFFFFFF), fontSize: 32, fontWeight: FontWeight.bold),),
                          ),
                        ),
                      ],
                    ),


                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.only (left: 8.0),
                    ),
                    Container(
                      height:700 ,
                      child: FutureBuilder(
                          future: getData(),
                          builder: (context, snapshot) {
                            if(snapshot.hasError)print('Error:${snapshot.error}');
                            print('Inside campaign list: ${snapshot.hasData}');
                            // if(!snapshot.hasData)  {
                            //   return const Center(child: Text('No Data..'),);
                            //
                            // }
                            return flag==0?lottieNothing():
                            ListView.builder(
                              itemCount: snapshot.data.length,
                              itemBuilder: (context,index){
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Container(
                                    width: 450,
                                    height: 450,
                                    color: Colors.white,
                                    // padding: EdgeInsets.only(left:8),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Text('#${index+1}',
                                            style: TextStyle(color: Color(
                                                0xff8d0909), fontSize: 34, fontWeight: FontWeight.bold),),
                                          SizedBox(height: 5,),
                                          Text('${snapshot.data![index]['title']}',
                                            style: TextStyle(color: Color(0xff8d0909), fontSize: 25,),textAlign: TextAlign.center,),
                                          Text('Venue : ${snapshot.data![index]['venue']}',
                                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                          Text('Time :${snapshot.data![index]['date']}',
                                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                          Text('Date :${snapshot.data![index]['time']}',
                                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                          Text('Details : ',
                                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),textAlign: TextAlign.center,),
                                          Text(' ${snapshot.data![index]['detail']}',
                                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),textAlign: TextAlign.center,),
                                          Text('Hospital :${snapshot.data![index]['hspt_name']}',
                                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),),
                                          Text('Place :${snapshot.data![index]['hos_place']}',
                                            style: TextStyle(color: Color(0xff000000), fontSize: 20,),),

                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },

                            );
                          }
                      ),
                    ),
                    //     SizedBox(height: 20,)




                  ],
                ),
              )
          )
      ),
    );
  }
}


