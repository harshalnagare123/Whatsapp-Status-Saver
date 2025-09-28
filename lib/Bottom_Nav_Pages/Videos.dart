import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'VideoView.dart';

class VideoHomePage extends StatefulWidget {
  @override
  _VideoHomePageState createState() => _VideoHomePageState();
}

class _VideoHomePageState extends State<VideoHomePage> {
  List<VideoInfo> videoPaths = [];
  Directory? whatsappDirectory;
  bool isDisposed = false; // Add this flag

  @override
  void initState() {
    super.initState();
    _loadVideos();
  }

  @override
  void dispose() {
    isDisposed = true; // Set the flag when disposing
    super.dispose();
  }

  Future<void> _loadVideos() async {
    var status = await _requestStoragePermission();

    if (isDisposed) return; // Check if disposed before further processing

    if (status.isGranted) {
      whatsappDirectory = await _getWhatsAppDirectory();

      if (whatsappDirectory != null) {
        Directory statusDirectory =
        Directory('${whatsappDirectory!.path}/Media/.Statuses');

        if (statusDirectory.existsSync()) {
          List<FileSystemEntity> files = statusDirectory.listSync();

          for (FileSystemEntity file in files) {
            if (isDisposed) return; // Check if disposed before processing each file

            if (file is File && _isVideoFile(file)) {
              VideoInfo videoInfo = VideoInfo(
                  videoPath: file.path,
                  thumbnail: await _getVideoThumbnail(file.path));

              if (!isDisposed) {
                // Check if disposed before updating state
                setState(() {
                  videoPaths.add(videoInfo);
                });
              }
            }
          }
        }
      } else {
        _logDirectoryNotFound();
      }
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

  bool _isVideoFile(FileSystemEntity file) {
    return file is File &&
        (file.path.toLowerCase().endsWith('.mp4') ||
            file.path.toLowerCase().endsWith('.mkv') ||
            file.path.toLowerCase().endsWith('.avi'));
  }

  Future<Uint8List> _getVideoThumbnail(String videoPath) async {
    final thumbnail = await VideoThumbnail.thumbnailData(
      video: videoPath,
      imageFormat: ImageFormat.JPEG,
      maxWidth: 200,
      quality: 25,
    );
    return thumbnail!;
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
              child: _buildVideoGrid(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoGrid() {
    if (videoPaths.isEmpty) {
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
      videoPaths = List.from(videoPaths.reversed); // Reverse the order of videos

      return Padding(
        padding: const EdgeInsets.only(top: 20, right: 15, left: 15, bottom: 20),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
          ),
          itemCount: videoPaths.length,
          itemBuilder: (context, index) {
            return _buildVideoItem(videoPaths[index]);
          },
        ),
      );
    }
  }

  Widget _buildVideoItem(VideoInfo videoInfo) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VideoView(videoPath: videoInfo.videoPath),
          ),
        );
      },
      child: Hero(
        tag: 'unique_tag_${videoInfo.videoPath}',
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            image: DecorationImage(
              image: MemoryImage(videoInfo.thumbnail),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: Icon(
              Icons.play_circle_fill,
              color: Colors.white,
              size: 50,
            ),
          ),
        ),
      ),
    );
  }
}

class VideoInfo {
  final String videoPath;
  final Uint8List thumbnail;

  VideoInfo({required this.videoPath, required this.thumbnail});
}

void main() {
  runApp(MaterialApp(
    home: VideoHomePage(),
  ));
}
