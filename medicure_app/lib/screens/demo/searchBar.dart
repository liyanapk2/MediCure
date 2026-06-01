import 'package:flutter/material.dart';

class DoctorSearchBar extends StatefulWidget {
  const DoctorSearchBar({Key? key}) : super(key: key);

  @override
  _DoctorSearchBarState createState() => _DoctorSearchBarState();
}

class _DoctorSearchBarState extends State<DoctorSearchBar> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _doctors = [
    'Dr. John Doe',
    'Dr. Jane Smith',
    'Dr. Sarah Johnson',
    'Dr. Michael Brown',
    'Dr. Olivia Lee',
  ];
  List<String> _searchResult = [];

  @override
  void initState() {
    super.initState();
    _searchResult = _doctors;
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    List<String> results = [];
    if (_searchController.text.isNotEmpty) {
      for (String doctor in _doctors) {
        if (doctor.toLowerCase().contains(_searchController.text.toLowerCase())) {
          results.add(doctor);
        }
      }
    } else {
      results = _doctors;
    }
    setState(() {
      _searchResult = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(

          child: Column(
            children: [
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search for a doctor',
                ),
              ),
              Container(
                height: 700,
                child: ListView.builder(
                  itemCount: _searchResult.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListTile(
                      title: Text(_searchResult[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
