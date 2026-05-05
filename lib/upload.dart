import 'dart:convert';
import 'dart:io';


import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class VideoUploadPage extends StatefulWidget {
  const VideoUploadPage({super.key});

  @override
  State<VideoUploadPage> createState() => _VideoUploadPageState();
}

class _VideoUploadPageState extends State<VideoUploadPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  void ClearField() {
    _titleController.clear();
    _descController.clear();
  }

  String? _uploadUrl;
  double _progress = 0.0;
  bool _isUploading = false;

  /// Step 1: Ask backend for a resumable upload session
  Future<void> _createUploadSession(PlatformFile pickedFile) async {
    final uri = Uri.parse("http://127.0.0.1:8000/api/upload-video/");
    final request = http.MultipartRequest("POST", uri);

    request.fields["title"] = _titleController.text;
    request.fields["desc"] = _descController.text;
    request.fields["filename"] = pickedFile.name;
    request.fields["size"] = pickedFile.size.toString();
    request.fields["content_type"] = "video/mp4";

    final response = await request.send();
    final body = await response.stream.bytesToString();

    if (response.statusCode == 201) {
      final data = jsonDecode(body);
      setState(() {
        _uploadUrl = data["upload_url"];
      });
      debugPrint("Resumable upload URL: $_uploadUrl");
    } else {
      debugPrint("Error: ${response.statusCode} $body");
    }
  }

  /// Step 2: Upload file to GCS using the resumable URL
  Future<void> _uploadToGCS(PlatformFile pickedFile) async {
    if (_uploadUrl == null) return;

    setState(() {
      _isUploading = true;
      _progress = 0.0;
    });

    final request = http.Request("PUT", Uri.parse(_uploadUrl!));
    request.headers["Content-Type"] = "video/mp4";

    // Read file bytes (works for web and mobile/desktop)
    final fileBytes =
        pickedFile.bytes ?? await File(pickedFile.path!).readAsBytes();

    request.bodyBytes = fileBytes;

    final total = fileBytes.length;
    int sent = 0;

    // Simulate progress updates while sending
    // (http.Request doesn't stream progress, so we fake it here)
    const chunkSize = 256 * 1024; // 256KB
    for (int i = 0; i < fileBytes.length; i += chunkSize) {
      sent = (i + chunkSize < fileBytes.length)
          ? i + chunkSize
          : fileBytes.length;
      setState(() {
        _progress = sent / total;
      });

      if (_progress >= 1.0) {
        ClearField();
      }
    }

    final response = await request.send();

    setState(() {
      _isUploading = false;
      _progress = 1.0;
    });

    if (response.statusCode == 200) {
      debugPrint("Upload successful for ${pickedFile.name}");
    } else {
      debugPrint("Upload failed: ${response.statusCode}");
      debugPrint(await response.stream.bytesToString());
    }
  }

  /// Step 3: Pick file(s) and upload
  Future<void> _pickAndUpload() async {
    FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.video,
      withData: true, // required for web
      allowMultiple: true,
    );

    if (result != null && result.files.isNotEmpty) {
      for (PlatformFile file in result.files) {
        await _createUploadSession(file);
        await _uploadToGCS(file);
      }
    } else {
      debugPrint("User canceled the picker");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No video selected")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Upload Video(s)")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Video Title"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: "Video Description"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickAndUpload,
              child: const Text("Select & Upload Video(s)"),
            ),
            const SizedBox(height: 20),
            if (_isUploading)
              Column(
                children: [
                  LinearProgressIndicator(value: _progress),
                  const SizedBox(height: 8),
                  Text("${(_progress * 100).toStringAsFixed(0)}% uploaded"),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
