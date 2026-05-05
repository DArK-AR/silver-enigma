import 'package:flutter/material.dart';


import 'package:flutter_application_1/videolist.dart';




void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unicorn Services',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: VideoListPage(), // main page shows list of videos
    );
  }
}

// class VideoApp extends StatefulWidget {
//   const VideoApp({super.key});

//   @override
//   State<VideoApp> createState() => _VideoAppState();
// }

// class _VideoAppState extends State<VideoApp> {
//   late VideoPlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         VideoPlayerController.networkUrl(
//             Uri.parse(
//               'https://storage.googleapis.com/unicorn-video/videos/video_2025-10-25_06-15-04.mp4',
//             ),
//           )
//           ..initialize().then((_) {
//             setState(() {});
//           });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Unicorn Video Player")),
//       body: Center(
//         child: _controller.value.isInitialized
//             ? AspectRatio(
//                 aspectRatio: _controller.value.aspectRatio,
//                 child: VideoPlayer(_controller),
//               )
//             : Container(),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             _controller.value.isPlaying
//                 ? _controller.pause()
//                 : _controller.play();
//           });
//         },
//         child: Icon(
//           _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
// }
