import "dart:convert";

import "package:flutter/material.dart";
import "package:http/http.dart";

import "../../connect/connect.dart";
class MultiCheck extends StatefulWidget {
  const MultiCheck({Key? key}) : super(key: key);

  @override
  State<MultiCheck> createState() => _MultiCheckState();
}

class _MultiCheckState extends State<MultiCheck> {
  var _check1;
  var _check2;
  var _check3;
  var _check4;
  var _checked=[];


  Future<dynamic> add() async {
    var data={
     'checked':[]
    };
    var response = await post(Uri.parse('${Con.url}/addDept.php'),body: data);
    print(response.body);

    if(response.statusCode==200){

      return jsonDecode(response.body);
    }

    else
      throw Exception('Failed to add Data');



  }
  @override
  Widget build(BuildContext context) {
    return  SafeArea(

        child: Scaffold(
          body: ListView(
            children: [
              CheckboxListTile(
                title: Text('Html'),
                  value: false,
                  onChanged: (val){
                    setState(() {
                      _check1=val;
                    });
                  }),
              CheckboxListTile(
                title: Text('Css'),
                  value: false,
                  onChanged: (val){
                    setState(() {
                      _check2=val;
                    });
                  }),
              CheckboxListTile(

                title: Text('Flutter'),
                  value: false,
                  onChanged: (val){
                    setState(() {
                      _check3=val;
                    });
                  }),
              CheckboxListTile(
                title: Text('Python'),
                  value: false,
                  onChanged: (val){
                    setState(() {
                      _check4=val;
                    });
                  }),
              ElevatedButton(
                onPressed: (){

                },
                child: Text('add+'),
              )
            ],
          ),

        ));
  }
}
