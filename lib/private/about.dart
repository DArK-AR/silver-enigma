import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("About Unicorn Services")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Unicorn Services",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "Unicorn Services is a free, browser-based tool designed to help users "
              "upload and share video content in HD quality quickly and easily. "
              "With Unicorn Services, you can upload and publicly share videos "
              "and access them anytime in your browser without installing any software or extensions.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              "Compatibility",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "- Works seamlessly on PC, Mac, Android, and iOS.\n"
              "- Accessible via any modern web browser.\n"
              "- No installation required.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              "Outstanding Features",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "- Upload and watch videos in just a few simple steps.\n"
              "- Different kinds of video niches available.\n"
              "- Preserves original quality and size of media.\n"
              "- 100% browser-based tool, no extensions or apps needed.\n"
              "- Works across all platforms and devices.\n"
              "- Anonymous usage: Unicorn Services does not collect any sensitive user data or history.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              "How to Use Unicorn Services",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "1. Open the Unicorn Services website (entertainmentcom.site) in your browser.\n"
              "2. Find and open the video you want to watch.\n"
              "3. Upload the video you want to share.\n"
              "4. Share the title of your video with your friends; they can search it in the search bar.\n"
              "5. Click on the video title you want to watch.\n"
              "6. Wait a few seconds for Unicorn Services to process and play the file on your device.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              "Support",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "If you encounter any errors or issues while using Unicorn Services, please contact us at:\n"
              "Email: ard43440@gmail.com",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
