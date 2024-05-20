import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../appbar.dart';

class ChooseFromGalleryPage extends StatelessWidget {
  const ChooseFromGalleryPage({super.key});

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
