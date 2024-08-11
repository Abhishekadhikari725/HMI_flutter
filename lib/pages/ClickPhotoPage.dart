import 'dart:io';
import 'dart:convert'; // Import dart:convert for jsonDecode
import 'package:first/Base_url.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:async/async.dart';
import '../appbar.dart';
import 'Takephoto.dart';
import 'package:camera/camera.dart';
import 'ResultPage.dart'; // Add import

class ClickPhotoPage extends StatefulWidget {
  final CameraDescription camera;

  const ClickPhotoPage({super.key, required this.camera});

  @override
  _ClickPhotoPageState createState() => _ClickPhotoPageState();
}

class _ClickPhotoPageState extends State<ClickPhotoPage> {
  String? _imagePath;

  Future<void> _navigateAndCaptureImage(BuildContext context) async {
    final imagePath = await Navigator.push<String>(
      context,
      MaterialPageRoute(
          builder: (context) => TakePictureScreen(camera: widget.camera)),
    );
    if (imagePath != null) {
      setState(() {
        _imagePath = imagePath;
      });
    }
  }

  Future<void> _uploadImage() async {
    if (_imagePath == null) return;

    var uri = Uri.parse(
        '$urls/upload'); // Replace 192.168.x.x with your local IP address
    var request = http.MultipartRequest('POST', uri);
    var file = await http.MultipartFile.fromPath('file', _imagePath!);
    request.files.add(file);

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var jsonResponse = jsonDecode(responseBody);

    if (jsonResponse['table_data'] != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => ResultPage(result: jsonResponse)),
      );
    } else {
      // Handle case where no table data is available
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("No Data"),
            content: Text(jsonResponse['message']),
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
              'Click a Photo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _navigateAndCaptureImage(context),
              child: Text('Click picture'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                backgroundColor: Color.fromARGB(255, 173, 186, 204),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                shadowColor: Colors.black.withOpacity(0.5),
                elevation: 5,
              ),
            ),
            SizedBox(height: 15),
            if (_imagePath != null)
              Center(
                child: Image.file(
                  File(_imagePath!),
                  height: 100,
                ),
              ),
            SizedBox(height: 20),
            Text(
              "Instructions:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("• Photo must be clear and serial no must be shown properly."),
            SizedBox(height: 5),
            Text("• Choose only one pic."),
            SizedBox(height: 5),
            Text("• Example is shown below:"),
            SizedBox(height: 20),
            Center(
              child: Image.asset(
                'assets/images/image_example.jpg', // Ensure this image exists in your assets folder
                height: 200,
              ),
            ),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: _uploadImage,
                child: Text('Check data about given Serial No.'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  backgroundColor: Color.fromARGB(255, 189, 190, 143),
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
