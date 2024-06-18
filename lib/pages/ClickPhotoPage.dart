import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../appbar.dart';
import 'Takephoto.dart';
import 'package:camera/camera.dart';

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
            SizedBox(height: 20),
            if (_imagePath != null)
              Center(
                child: Image.file(
                  File(_imagePath!),
                  height: 200,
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
                onPressed: () {
                  // Handle check data
                  print('Check data about given Serial No.');
                },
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

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      // Handle the selected image file
      print('Image selected: ${pickedFile.path}');
    } else {
      print('No image selected.');
    }
  }
}
