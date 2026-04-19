import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class PhotoPage extends StatefulWidget {
  const PhotoPage({super.key});

  @override
  State<PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<PhotoPage> {
  final ImagePicker _picker = ImagePicker();

  int selectedIndex = -1;

  List<String> images = [
    "assets/images/white.jpg",
  ];

  /// take photo from camera
  Future<void> openCamera() async {
    final XFile? photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (photo != null) {
      setState(() {
        images.insert(0, photo.path);
        selectedIndex = 0;
      });
    }
  }

  /// pick from gallery
  Future<void> openGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() {
        images.insert(0, image.path);
        selectedIndex = 0;
      });
    }
  }

  bool isAsset(String path) => path.startsWith("assets/");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Зураг сонгох",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt, color: Colors.black),
            onPressed: openCamera,
          ),
          IconButton(
            icon: const Icon(Icons.photo_library, color: Colors.black),
            onPressed: openGallery,
          ),
        ],
      ),

      body: Stack(
        children: [
          GridView.builder(
            padding: const EdgeInsets.all(4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: images.length,
            itemBuilder: (context, index) {
              final image = images[index];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: isAsset(image)
                          ? Image.asset(image, fit: BoxFit.cover)
                          : Image.file(File(image), fit: BoxFit.cover),
                    ),

                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          color: selectedIndex == index
                              ? Colors.blue
                              : Colors.transparent,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          /// BUTTON
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (selectedIndex != -1) {
                    Navigator.pop(context, images[selectedIndex]);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text("Сонгох"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}