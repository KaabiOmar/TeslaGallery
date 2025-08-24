import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/gallery/view/gallery_screen.dart';

void main() {
  runApp(const ProviderScope(child: TeslaGalleryApp()));
}

class TeslaGalleryApp extends StatelessWidget {
  const TeslaGalleryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tesla Gallery',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const GalleryScreen(),
    );
  }
}
