import 'package:flutter/material.dart';

class AttendancePage extends StatefulWidget {
  @override
  _AttendancePageState createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  List<bool> _attendanceList = [];

  @override
  void initState() {
    super.initState();
    // Initialize the attendance list with false values for each item.
    _attendanceList = List.generate(10, (index) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Attendance'),
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Student ${index + 1}'),
            trailing: Switch(
              value: _attendanceList[index],
              onChanged: (value) {
                setState(() {
                  _attendanceList[index] = value;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
