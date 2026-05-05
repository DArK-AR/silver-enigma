import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/videoplay.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class VideoSearchPage extends StatefulWidget {
  const VideoSearchPage({super.key});

  @override
  State<VideoSearchPage> createState() => _VideoSearchPageState();
}

class _VideoSearchPageState extends State<VideoSearchPage> {
  List<dynamic> _videos = [];
  List<dynamic> _filteredVideos = [];
  bool _loading = true;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchVideos();
    _searchController.addListener(_filterVideos);
  }

  Future<void> _fetchVideos() async {
    try {
      final uri = Uri.parse("http://127.0.0.1:8000/api/videos/");
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _videos = data;
          _filteredVideos = data; // initially show all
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

  void _filterVideos() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredVideos = _videos.where((video) {
        final title = (video["title"] ?? "").toString().toLowerCase();
        return title.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Search Video")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      labelText: "Enter video title",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _filteredVideos.length,
                    itemBuilder: (context, index) {
                      final video =
                          _filteredVideos[index] as Map<String, dynamic>;
                      final title = video["title"]?.toString() ?? "Untitled";
                      final uploadedAtRaw =
                          video["uploaded_at"]?.toString() ?? "";
                      final videoUrl = video["file"]?.toString() ?? "";
                      final description =
                          video["desc"]?.toString() ?? "description missing";

                      //  Format date
                      String uploadedAt = uploadedAtRaw;
                      if (uploadedAtRaw.isNotEmpty) {
                        try {
                          final dt = DateTime.parse(uploadedAtRaw);
                          uploadedAt = DateFormat(
                            "dd MMM yyyy, hh:mm a",
                          ).format(dt);
                        } catch (e) {
                          uploadedAt = uploadedAtRaw;
                        }
                      }

                      return ListTile(
                        title: Text(title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [Text(description), Text(uploadedAt)],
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
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
