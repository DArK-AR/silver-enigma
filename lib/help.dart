import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Help - How to Use Unicorn Service"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Help Guide",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Unicorn Service is a browser-based platform that allows you to upload, share, and watch short videos. "
              "This guide explains how to use the service on Android, iPhone, and PC.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Android Section
            const Text("Using Unicorn Service on Android",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "1. Open any modern browser (such as Chrome) on your Android device.\n"
              "2. Navigate to the Unicorn Service website.\n"
              "3. Use the Upload option to select a short video from your phone.\n"
              "4. Provide a title and description, then confirm upload.\n"
              "5. Once uploaded, your video will appear on the main page.\n"
              "6. Tap on any video title row to watch your own or other users’ videos.\n"
              "7. Use the search bar to find specific videos by title.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // iPhone Section
            const Text("Using Unicorn Service on iPhone",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "1. Launch Safari or any modern browser on your iPhone.\n"
              "2. Visit the Unicorn Service website.\n"
              "3. Select the Upload option and choose a video from your gallery.\n"
              "4. Enter a title and description, then upload.\n"
              "5. Your video will be listed on the main page with others.\n"
              "6. Tap a video title row to watch.\n"
              "7. Use the search bar to quickly locate videos by title.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // PC Section
            const Text("Using Unicorn Service on PC",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "1. Open a modern browser such as Chrome, Edge, or Firefox.\n"
              "2. Go to the Unicorn Service website.\n"
              "3. Click on Upload and select a video file from your computer.\n"
              "4. Provide a title and description, then upload.\n"
              "5. Your video will appear on the main page along with other uploads.\n"
              "6. Click on any video title row to watch.\n"
              "7. Use the search bar to find videos by entering the title.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Summary
            const Text("Summary",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text(
              "Unicorn Service works seamlessly across Android, iPhone, and PC. "
              "The workflow is simple: Upload → Watch → Search. "
              "This ensures that users can share creative short videos, enjoy content from others, "
              "and quickly find what they are looking for.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text("Search Page",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),

            // Centered Images
            Center(
              child: Image.network(
                "https://res.cloudinary.com/dn08na1dg/image/upload/v1777643071/photo_2026-05-01_03-22-55_thi4i0.jpg",
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text("Main Page",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),

            Center(
              child: Image.network(
                "https://res.cloudinary.com/dn08na1dg/image/upload/v1777643071/photo_2026-05-01_03-23-04_dwjlh4.jpg",
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text("Search Page",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),

            Center(
              child: Image.network(
                "https://res.cloudinary.com/dn08na1dg/image/upload/v1777643071/photo_2026-05-01_03-23-10_njsg3k.jpg",
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            const Text("Short Page",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),

            Center(
              child: Image.network(
                "https://res.cloudinary.com/dn08na1dg/image/upload/v1777643806/photo_2026-05-01_06-56-25_afiamv.jpg",
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
