import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

class TakePictureScreen extends StatefulWidget {
  final CameraDescription camera;

  const TakePictureScreen({super.key, required this.camera});

  @override
  _TakePictureScreenState createState() => _TakePictureScreenState();
}

class _TakePictureScreenState extends State<TakePictureScreen> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    _controller = CameraController(
      widget.camera,
      ResolutionPreset.high,
    );
    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    try {
      await _initializeControllerFuture;
      final image = await _controller.takePicture();
      final croppedImagePath = await _cropAndRotateImage(image.path);
      Navigator.pop(context, croppedImagePath);
    } catch (e) {
      print(e);
    }
  }

  Future<String> _cropAndRotateImage(String imagePath) async {
    final originalFile = File(imagePath);
    final originalImage = img.decodeImage(await originalFile.readAsBytes());

    // Define the rectangle for cropping (modify these values as needed)
    const int cropX = 95;
    const int cropY = 645;
    const int cropWidth = 100;
    const int cropHeight = 480;

    final croppedImage =
        img.copyCrop(originalImage!, cropY, cropX, cropWidth, cropHeight);

    // Rotate the image if necessary
    final rotatedImage = img.copyRotate(croppedImage, 90);

    final croppedFilePath = '${imagePath}_cropped.jpg';
    final croppedFile = File(croppedFilePath);
    await croppedFile.writeAsBytes(img.encodeJpg(rotatedImage));
    return croppedFilePath;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Danfoss')),
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Stack(
              children: [
                CameraPreview(_controller),
                CameraOverlay(),
              ],
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.camera_alt),
        onPressed: _takePicture,
      ),
    );
  }
}

class CameraOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.7),
          ),
        ),
        Center(
          child: Container(
            width: 250,
            height: 60,
            decoration: BoxDecoration(
              color: Color.fromARGB(0, 66, 234, 225).withOpacity(0.5),
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
        ),
        Positioned(
          bottom: 320, // Adjust this value as needed
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              "Place serial number here",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
