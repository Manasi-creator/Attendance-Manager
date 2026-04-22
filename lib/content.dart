import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:attendance_manager/config/configurations.dart';

class Content extends StatefulWidget {
  const Content({super.key});
  @override
  State<StatefulWidget> createState() {
    return ContentState();
  }
}

class ContentState extends State<Content> {
  void _showToggleDialog(int index) async {
    final result = await showDialog<int>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Toggle Attendance'),
          content: Text(
            'Mark as Present or Absent for ${Configurations.attendance[index][0]}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(1),
              child: const Text('Present'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(0),
              child: const Text('Absent'),
            ),
          ],
        );
      },
    );
    if (result != null) {
      setState(() {
        Configurations.attendance[index][1] = result;
      });
      await Configurations.saveAttendance();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Content"),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: Configurations.attendance.length,
          itemBuilder: (context, index) {
            String date = Configurations.attendance[index][0].toString();
            bool pamarker = Configurations.attendance[index][1] == 1;
            return GestureDetector(
              onTap: () => _showToggleDialog(index),
              child: Container(
                margin: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(date, style: const TextStyle(fontSize: 20)),
                    CircleAvatar(
                      backgroundColor: pamarker ? Colors.green : Colors.red,
                      child: Text(
                        pamarker ? "P" : "A",
                        style: pamarker
                            ? null
                            : const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
