import 'package:flutter/material.dart';

class FullScreenImage extends StatelessWidget {
  final Image img;

  const FullScreenImage({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: GestureDetector(
        child: Center(
          child: Hero(
            tag: 'fullscreen-img',
            child: img,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}