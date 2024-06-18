import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../appbar.dart';
import 'ChoosefromGallery.dart';
import 'ManualEntryPage.dart';
import 'ClickPhotoPage.dart'; // Import the new camera screen

class HomePage extends StatelessWidget {
  final CameraDescription camera;

  const HomePage({Key? key, required this.camera}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Hide system UI overlays
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    return Scaffold(
      appBar: buildHomePageAppBar(context), // Use the custom AppBar
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/electronics_background.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildOptionButton(
                  context,
                  icon: Icons.photo_library,
                  label: "Choose photo from gallery",
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ChooseFromGalleryPage()),
                  ),
                ),
                SizedBox(height: 20),
                buildOptionButton(
                  context,
                  icon: Icons.camera_alt,
                  label: "Click picture",
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ClickPhotoPage(camera: camera)),
                  ),
                ),
                SizedBox(height: 20),
                buildOptionButton(
                  context,
                  icon: Icons.edit,
                  label: "Manual entry",
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ManualEntryPage()),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildOptionButton(BuildContext context,
      {required IconData icon,
      required String label,
      required VoidCallback onPressed}) {
    return SizedBox(
      width: 300, // Adjust width as needed
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
          backgroundColor: Color(0xFF3A7BD5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          shadowColor: Colors.black.withOpacity(0.5),
          elevation: 5,
        ),
        icon: Icon(icon, size: 28),
        label: Text(
          label,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        onPressed: onPressed,
      ),
    );
  }
}
