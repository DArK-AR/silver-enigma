// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_application_1/videoplay.dart';
// // import 'package:http/http.dart' as http;

// // class VideoListPage extends StatefulWidget {

// //   const VideoListPage({super.key});

// //   @override
// //   State<VideoListPage> createState() => _VideoListPageState();
// // }

// // class _VideoListPageState extends State<VideoListPage> {
// //   List<dynamic> _videos = []; // FIX: was List<String>
// //   bool _loading = true;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _fetchVideos();
// //   }

// //   Future<void> _fetchVideos() async {
// //     try {
// //       final uri = Uri.parse("http://127.0.0.1:8000/api/videos/");
// //       final response = await http.get(uri);

// //       if (response.statusCode == 200) {
// //         final data = jsonDecode(response.body);

// //         // If your API returns a list of video objects
// //         setState(() {
// //           _videos = data;
// //           _loading = false;
// //         });
// //       } else {
// //         print("Error: ${response.statusCode}");
// //         setState(() {
// //           _loading = false;
// //         });
// //       }
// //     } catch (e) {
// //       print("Exception: $e");
// //       setState(() {
// //         _loading = false;
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Videos")),
// //       body: _loading
// //           ? const Center(child: CircularProgressIndicator())
// //           : ListView.builder(
// //               itemCount: _videos.length,
// //               itemBuilder: (context, index) {
// //                 final video = _videos[index] as Map<String, dynamic>; // FIX
// //                 return ListTile(
// //                   title: Text(video["title"] ?? "Untitled"),
// //                   subtitle: Text(video["uploaded_at"] ?? ""),
// //                   trailing: const Icon(Icons.play_arrow),
// //                   onTap: () {
// //                     Navigator.push(
// //                       context,
// //                       MaterialPageRoute(
// //                         builder: (_) =>
// //                             VideoPlayerPage(videoUrl: video["videoUrl"]),
// //                       ),
// //                     );
// //                   },
// //                 );
// //               },
// //             ),
// //     );
// //   }
// // }

//  working block
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/help.dart';
import 'package:flutter_application_1/private/about.dart';
import 'package:flutter_application_1/private/contact.dart';
import 'package:flutter_application_1/private/faq.dart';
import 'package:flutter_application_1/private/howtouse.dart';
import 'package:flutter_application_1/private/report_issue.dart';
import 'package:flutter_application_1/search.dart';
import 'package:flutter_application_1/upload.dart';
import 'package:flutter_application_1/videoplay.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class VideoListPage extends StatefulWidget {
  const VideoListPage({super.key});

  @override
  State<VideoListPage> createState() => _VideoListPageState();
}

class _VideoListPageState extends State<VideoListPage> {
  List<dynamic> _videos = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchVideos();
  }

  Future<void> _fetchVideos() async {
    try {
      final uri = Uri.parse("http://127.0.0.1:8000/api/videos/");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _videos = data;
          _loading = false;
        });
      } else {
        debugPrint("Error: ${response.statusCode}");
        setState(() {
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint("Exception: $e");
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("UnicornTech"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 30),
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VideoUploadPage(),
                  ),
                );
              },
              child: Row(
                children: const [
                  Icon(Icons.upload, color: Colors.white, size: 20), // 👈 icon
                  SizedBox(width: 6), // spacing between icon and text
                  Text('Upload', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VideoSearchPage(),
                  ), // replace with your SearchPage
                );
              },
              child: Row(
                children: const [
                  Icon(Icons.search, color: Colors.white, size: 20),
                  SizedBox(width: 6),
                  Text('Search', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HelpPage(),
                  ), // replace with your HelpPage
                );
              },
              child: Row(
                children: const [
                  Icon(Icons.help_outline, color: Colors.white, size: 20),
                  SizedBox(width: 6),
                  Text('Help', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: List.generate(_videos.length, (index) {
                          final video = _videos[index] as Map<String, dynamic>;
                          final title =
                              video["title"]?.toString() ?? "Untitled";
                          final uploadedAtRaw =
                              video["uploaded_at"]?.toString() ?? "";
                          final videoUrl = video["file"]?.toString() ?? "";
                          final description =
                              video["desc"]?.toString() ??
                              "description missing";

                          // Format date
                          String uploadedAt = uploadedAtRaw;
                          if (uploadedAtRaw.isNotEmpty) {
                            try {
                              final dt = DateTime.parse(uploadedAtRaw);
                              uploadedAt = DateFormat(
                                "dd MMM yyyy, hh:mm a",
                              ).format(dt);
                            } catch (e) {
                              uploadedAt =
                                  uploadedAtRaw; // fallback if parsing fails
                            }
                          }

                          return Column(
                            children: [
                              ListTile(
                                title: Text(title),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(description),
                                    Text(uploadedAt),
                                  ],
                                ),
                                trailing: const Icon(Icons.play_arrow),
                                onTap: () {
                                  debugPrint("Video URL: $videoUrl");
                                  if (videoUrl.isNotEmpty) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            VideoPlayerPage(videoUrl: videoUrl),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text("Video URL missing"),
                                      ),
                                    );
                                  }
                                },
                              ),
                              const Divider(height: 1, thickness: 1),
                            ],
                          );
                        }),
                      ),
                    ),
                  ),
                  // 👇 Divider below the scroll view
                  const Divider(height: 2, thickness: 2, color: Colors.black),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AboutPage(),
                            ),
                          );
                        },
                        child: Text('About ',
                        style: TextStyle(color: Colors.black),),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HowToUsePage(),
                            ),
                          );
                        },
                        child: Text('How to Use',
                        style: TextStyle(color: Colors.black)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => FAQPage()),
                          );
                        },
                        child: Text('FAQ'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text('Privacy Policy',
                        style:  TextStyle(color: Colors.black),),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text('Terms & Condition',
                        style: TextStyle(color: Colors.black),),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ContactUsPage(),
                            ),
                          );
                        },
                        child: Text("Contact Us",
                        style: TextStyle(color: Colors.black),),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReportIssuePage(),
                            ),
                          );
                        },
                        child: Text('Report Issue',
                        style: TextStyle(color: Colors.black),),
                      ),
                    ],
                  ),
                  Text('© 2026 from UnicornTech'),
                ],
              ),
      ),
    );
  }
}
