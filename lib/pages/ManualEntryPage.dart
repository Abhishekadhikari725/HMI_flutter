import 'dart:convert';
import 'package:first/Base_url.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../appbar.dart';
import 'ResultPage.dart';

class ManualEntryPage extends StatefulWidget {
  const ManualEntryPage({super.key});

  @override
  _ManualEntryPageState createState() => _ManualEntryPageState();
}

class _ManualEntryPageState extends State<ManualEntryPage> {
  final TextEditingController _controller = TextEditingController();

  Future<void> _checkData() async {
    final serialNumber = _controller.text.trim();
    if (serialNumber.isEmpty) {
      _showAlertDialog("Error", "Please enter a serial number.");
      return;
    }

    var uri = Uri.parse('$urls/manualserial'); // Update to your server endpoint
    var response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"serial_number": serialNumber}),
    );

    var jsonResponse = jsonDecode(response.body);

    if (jsonResponse['table_data'] != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ResultPage(result: jsonResponse)),
      );
    } else {
      // Handle case where no table data is available
      _showAlertDialog("No Data", jsonResponse['message']);
    }
  }

  void _showAlertDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: <Widget>[
            TextButton(
              child: Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context, "Danfoss"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manual Entry',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter Serial Number',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Instructions:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("• Enter the serial number correctly."),
            SizedBox(height: 5),
            Text("• Double-check for accuracy."),
            SizedBox(height: 5),
            Text("• Example format: 1234567890."),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: _checkData,
                child: Text('Check data about given Serial No.'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  backgroundColor: Color.fromARGB(255, 189, 179, 154),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  shadowColor: Colors.black.withOpacity(0.5),
                  elevation: 5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
