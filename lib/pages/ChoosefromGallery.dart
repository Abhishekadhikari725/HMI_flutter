import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:async/async.dart';
import '../appbar.dart';
import 'ResultPage.dart'; 

class ChooseFromGalleryPage extends StatefulWidget {
  const ChooseFromGalleryPage({super.key});

  @override
  _ChooseFromGalleryPageState createState() => _ChooseFromGalleryPageState();
}

class _ChooseFromGalleryPageState extends State<ChooseFromGalleryPage> {
  File? _selectedImage;

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      File? croppedFile = await _cropImage(pickedFile.path);
      if (croppedFile != null) {
        setState(() {
          _selectedImage = croppedFile;
        });
      }
    } else {
      print('No image selected.');
    }
  }

  Future<File?> _cropImage(String imagePath) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imagePath,
      aspectRatioPresets: [
        CropAspectRatioPreset.square,
        CropAspectRatioPreset.ratio3x2,
        CropAspectRatioPreset.original,
        CropAspectRatioPreset.ratio4x3,
        CropAspectRatioPreset.ratio16x9,
      ],
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.deepOrange,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          minimumAspectRatio: 1.0,
        ),
      ],
    );
    return croppedFile != null ? File(croppedFile.path) : null;
  }

  Future<void> _uploadImage() async {
    if (_selectedImage == null) return;

    var uri = Uri.parse('http://192.168.100.45:5000/upload');
    var request = http.MultipartRequest('POST', uri);
    var file = await http.MultipartFile.fromPath('file', _selectedImage!.path);
    request.files.add(file);

    var response = await request.send();
    if (response.statusCode == 200) {
      var responseBody = await response.stream.bytesToString();
      var jsonResponse = jsonDecode(responseBody);

      // Navigate to ResultPage with the response
      Navigator.push(
        context as BuildContext,
        MaterialPageRoute(builder: (context) => ResultPage(result: jsonResponse)),
      );
    } else {
      print('Upload failed');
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
              'Choose Photo from Gallery',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => pickImage(ImageSource.gallery),
              child: Text('Choose photo from gallery'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                backgroundColor: Color.fromARGB(255, 169, 193, 225),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                shadowColor: Colors.black.withOpacity(0.5),
                elevation: 5,
              ),
            ),
            SizedBox(height: 15),
            if (_selectedImage != null)
              Column(
                children: [
                  Text(
                    'Preview:',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15,width: 20,),
                  Image.file(
                    _selectedImage!,
                    height: 80,
                  ),
                  SizedBox(height: 30),
                ],
              ),
            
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
                height: 100,
              ),
            ),
            Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: _uploadImage,
                child: Text('Check data about given Serial No.'),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  backgroundColor: Color.fromARGB(255, 200, 209, 112),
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
