import 'package:avatar_carousel_picker/avatar_item.dart';
import 'package:flutter/material.dart';
import 'package:avatar_carousel_picker/avatar_carousel_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Avatar Picker Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AvatarDemoPage(),
    );
  }
}

class AvatarDemoPage extends StatefulWidget {
  const AvatarDemoPage({super.key});

  @override
  State<AvatarDemoPage> createState() => _AvatarDemoPageState();
}

class _AvatarDemoPageState extends State<AvatarDemoPage> {
  int selectedIndex = 0;
  String? customAvatar;

  final avatars = [
    AvatarItem.asset('assets/avatar1.png'),
    AvatarItem.asset('assets/avatar2.png'),
    AvatarItem.asset('assets/avatar3.png'),
    AvatarItem.asset('assets/avatar4.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Avatar Carousel Picker')),
      body: Center(
        child: AvatarCarouselPicker(
          avatars: avatars,
          selectedIndex: selectedIndex,
          customAvatarPath: customAvatar,
          onChanged: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          onAddCustomAvatar: () {
            setState(() {
              customAvatar = "/fake/path/to/image.png";
              selectedIndex = avatars.length;
            });
          },
        ),
      ),
    );
  }
}
