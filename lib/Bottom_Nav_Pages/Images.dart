import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:flutter_native_api/flutter_native_api.dart';

import 'ImageView.dart';

class ImageHomePage extends StatefulWidget {
  @override
  _ImageHomePageState createState() => _ImageHomePageState();
}

class _ImageHomePageState extends State<ImageHomePage> {
  List<String> imagePaths = [];
  Directory? whatsappDirectory;

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    var status = await _requestStoragePermission();

    if (status.isGranted) {
      whatsappDirectory = await _getWhatsAppDirectory();

      if (whatsappDirectory != null) {
        Directory statusDirectory =
        Directory('${whatsappDirectory!.path}/Media/.Statuses');

        if (statusDirectory.existsSync()) {
          List<FileSystemEntity> files = statusDirectory.listSync();

          for (FileSystemEntity file in files) {
            if (file is File && _isImageFile(file)) {
              imagePaths.add(file.path);
            }
          }
        }
      } else {
        _logDirectoryNotFound();
      }

      setState(() {});
    } else {
      // Handle the case where permission is denied.
      print('Storage permission is not granted.');
    }
  }

  Future<PermissionStatus> _requestStoragePermission() async {
    var status = await Permission.storage.request();
    return status;
  }

  Future<Directory?> _getWhatsAppDirectory() async {
    List<String> potentialPaths = [
      '/storage/emulated/0', // Internal storage
      '/storage/emulated/legacy', // Legacy path for some devices
      '/sdcard', // Common SD card path
    ];

    List<String> whatsappFolders = [
      'WhatsApp',
      'WhatsApp Business',
      'GBWhatsApp',
    ];

    for (String path in potentialPaths) {
      for (String whatsappFolder in whatsappFolders) {
        Directory directory = Directory('$path/$whatsappFolder');
        if (directory.existsSync()) {
          return directory;
        }
      }
    }

    // Check the specific path you mentioned
    String specificPath = '/storage/emulated/0/Android/media/com.whatsapp/WhatsApp/Media/.Statuses';
    Directory specificDirectory = Directory(specificPath);
    if (specificDirectory.existsSync()) {
      return specificDirectory;
    }

    _logDirectoryNotFound();
    return null;
  }


  void _logDirectoryNotFound() {
    print('WhatsApp directory not found in potential paths.');
  }

  bool _isImageFile(FileSystemEntity file) {
    return file is File &&
        (file.path.toLowerCase().endsWith('.jpg') ||
            file.path.toLowerCase().endsWith('.jpeg') ||
            file.path.toLowerCase().endsWith('.png'));
  }

  void _shareImage(String imagePath) async {
    try {
      FlutterNativeApi.shareImage(imagePath);
    } catch (e) {
      print("Error sharing image: $e");
    }
  }

  void _downloadImage(String imagePath) async {
    try {
      await ImageGallerySaver.saveFile(imagePath).then((value) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Center(
              child: Text(
                "Image Saved",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        );
      });
    } catch (e) {
      print("Error downloading image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 5),
            Expanded(
              child: _buildImageGrid(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageGrid() {
    if (imagePaths.isEmpty) {
      return Center(
        child: Text(
          'No status available',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    } else {
      imagePaths = List.from(imagePaths.reversed); // Reverse the order of images

      return Padding(
        padding: const EdgeInsets.only(top: 20, right: 15, left: 15, bottom: 20),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
          ),
          itemCount: imagePaths.length,
          itemBuilder: (context, index) {
            return _buildImageItem(imagePaths[index], index);
          },
        ),
      );
    }
  }

  Widget _buildImageItem(String imagePath, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ImageView(imagePaths: imagePaths, initialIndex: index),
          ),
        );
      },
      child: Hero(
        tag: 'unique_tag_$index',
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            image: DecorationImage(
              image: FileImage(File(imagePath)),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // Image Container
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    image: DecorationImage(
                      image: FileImage(File(imagePath)),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              // Buttons Container
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: Icon(Icons.download),
                        color: Colors.white,
                        onPressed: () => _downloadImage(imagePath),
                      ),
                      IconButton(
                        icon: Icon(Icons.share),
                        color: Colors.white,
                        onPressed: () => _shareImage(imagePath),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: ImageHomePage(),
  ));
}