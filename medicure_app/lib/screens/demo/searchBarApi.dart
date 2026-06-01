
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Doctor {
  final int id;
  final String name;
 // final String department;

  Doctor({required this.id, required this.name});

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'],
      name: json['name'],
      // department: json['department'],
    );
  }
}

class DoctorSearchResult {
  final List<Doctor> doctors;

  DoctorSearchResult({required this.doctors});

  factory DoctorSearchResult.fromJson(Map<String, dynamic> json) {
    List<dynamic> doctorList = json['doctors'];
    List<Doctor> doctors = doctorList.map((doctorJson) => Doctor.fromJson(doctorJson)).toList();
    return DoctorSearchResult(doctors: doctors);
  }
}
class DoctorSearchBar2 extends StatefulWidget {
  @override
  _DoctorSearchBar2State createState() => _DoctorSearchBar2State();
}

class _DoctorSearchBar2State extends State<DoctorSearchBar2> {
  final TextEditingController _searchController = TextEditingController();
  List<Doctor> _doctors = [];

  Future<dynamic> _searchDoctors(String query) async {
    // Make a GET request to the PHP API to search for doctors
    String apiUrl = 'http://192.168.49.139/searchDoctors.php?query=$query';
    var response = await http.get(Uri.parse(apiUrl));

    // Parse the response and update the search results
    DoctorSearchResult result = DoctorSearchResult.fromJson(json.decode(response.body));
    setState(() {
      _doctors = result.doctors;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
            children: <Widget>[
            TextField(
            controller: _searchController,
            decoration: InputDecoration(
            hintText: 'Search for doctors...',
        ),
        onChanged: (value) {
          setState(() {});
        },
      )
,

        Expanded(
        child: FutureBuilder(
      future: _searchDoctors(_searchController.text),
      builder: (context, snapshot) {
      if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.data!.doctors.isEmpty) {
          return Center(
            child: Text('No doctors found.'),
          );
        }


      return ListView.builder(
        itemCount: snapshot.data!.doctors.length,
        itemBuilder: (context, index) {
          Doctor doctor = snapshot.data!.doctors[index];
          return ListTile(
            title: Text(doctor.name),
           // subtitle: Text(doctor.department),
          );
        },
      );
      },

      ),
      ),

      ],
      )),
    );
    }
}
