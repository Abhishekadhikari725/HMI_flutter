import 'package:flutter/material.dart';
import '../appbar.dart';

class ManualEntryPage extends StatelessWidget {
  const ManualEntryPage({super.key});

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
                onPressed: () {
                  // Handle check data
                  print('Check data about given Serial No.');
                },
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
