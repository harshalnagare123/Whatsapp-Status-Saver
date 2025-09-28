import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_native_api/flutter_native_api.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';

class ImageView extends StatefulWidget {
  final List<String> imagePaths;
  final int initialIndex;

  ImageView({required this.imagePaths, required this.initialIndex});

  @override
  _ImageViewState createState() => _ImageViewState();
}

class _ImageViewState extends State<ImageView> {
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  void _downloadImage(BuildContext context) async {
    try {
      await ImageGallerySaver.saveFile(widget.imagePaths[_currentIndex]).then((value) {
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

  void _shareImage() {
    try {
      FlutterNativeApi.shareImage(widget.imagePaths[_currentIndex]);
    } catch (e) {
      print("Error sharing image: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Download Images",
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GestureDetector(
        onVerticalDragUpdate: (details) {
          // Handle vertical scroll (up or down)
          if (details.primaryDelta! < 0) {
            // Scroll down
            print('Scrolled down');
            // Call your function for scrolling down
          } else if (details.primaryDelta! > 0) {
            // Scroll up
            print('Scrolled up');
            // Call your function for scrolling up
          }
        },
        onHorizontalDragUpdate: (details) {
          // Handle horizontal scroll (left or right)
          if (details.primaryDelta! < 0) {
            // Scroll right
            print('Scrolled right');
            _handleScrollRight();
          } else if (details.primaryDelta! > 0) {
            // Scroll left
            print('Scrolled left');
            _handleScrollLeft();
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Hero(
                  tag: widget.imagePaths[_currentIndex],
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: widget.imagePaths.length,
                      itemBuilder: (context, index) {
                        return Image.file(
                          File(widget.imagePaths[index]),
                          fit: BoxFit.contain,
                        );
                      },
                      onPageChanged: (index) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 30.0, top: 10),
              child: Container(
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton.icon(
                        onPressed: () => _downloadImage(context),
                        icon: Icon(Icons.download, color: Colors.white, size: 20),
                        label: Text(
                          'Download',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 20,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton.icon(
                        onPressed: _shareImage,
                        icon: Icon(Icons.share, color: Colors.white, size: 20),
                        label: Text(
                          '  Share  ',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleScrollLeft() {
    if (_currentIndex > 0) {
      _pageController.animateToPage(
        _currentIndex - 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // You can add some visual feedback or implement a loop behavior
      print('Already at the beginning');
    }
  }

  void _handleScrollRight() {
    if (_currentIndex < widget.imagePaths.length - 1) {
      _pageController.animateToPage(
        _currentIndex + 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // You can add some visual feedback or implement a loop behavior
      print('Already at the end');
    }
  }
}
