import 'package:flutter/material.dart';

List<String> images = [
  "assets/image-source/bird.jpg",
  "assets/image-source/bird2.jpg",
  "assets/image-source/insect.jpg",
  "assets/image-source/girl.jpg",
  "assets/image-source/man.jpg",
];

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: ImageGallery(),
));

class ImageGallery extends StatefulWidget {
  const ImageGallery({super.key});

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<ImageGallery> {
  int currentIndex = 0;

  void goToPrevious() {
    setState(() {
      currentIndex = (currentIndex - 1 + images.length) % images.length;
    });
  }

  void goToNext() {
    setState(() {
      currentIndex = (currentIndex + 1) % images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: Text('Image viewer (${currentIndex + 1}/${images.length})'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: goToPrevious,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: goToNext,
            ),
          ),
        ],
      ),
      body: Image.asset(
        images[currentIndex],
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }
}