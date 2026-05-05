import 'package:flutter/material.dart';

class HowToUsePage extends StatelessWidget {
  const HowToUsePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("How to Use UnicornTech")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "How to Use UnicornTech",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "UnicornTech is designed to provide a seamless experience for users who wish to upload, "
              "share, and enjoy short video content. The platform ensures that creators can easily "
              "publish their work, while viewers can conveniently discover and watch videos uploaded "
              "by themselves or others. Below is a detailed guide on how to use UnicornTech effectively.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("1. Uploading Short Videos", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "To begin sharing your content, navigate to the Upload section of the platform. "
              "You will be prompted to provide a video title and a brief description that summarizes "
              "the nature of your video. Once these details are entered, select the video file from "
              "your device and proceed with the upload. The system will process your submission, and "
              "upon successful upload, your video will be displayed on the main page alongside other "
              "recently uploaded content. This ensures that your creative work is immediately visible "
              "to both you and the wider community.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("2. Watching Videos", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Once videos are uploaded, they appear in a structured list on the main page. Each entry "
              "includes the video title, a short description, and a timestamp indicating when the video "
              "was uploaded. To watch a video, simply click on the title row. This action will open the "
              "video player interface, allowing you to view your own uploads or explore content shared "
              "by other users. The intuitive design ensures that accessing video content is straightforward "
              "and requires minimal effort.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("3. Searching for Specific Videos", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "UnicornTech provides a powerful search feature to help users quickly locate specific videos. "
              "At the top of the main page, you will find a search box labeled 'Enter video title.' "
              "By typing the title or part of the title into this field, the system will filter the list "
              "to display only those videos that match your query. This functionality is particularly useful "
              "for users who have uploaded multiple videos or for viewers seeking specific content among "
              "a wide range of available entries.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("4. Overall Workflow", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "The overall workflow of UnicornTech can be summarized as Upload → Watch → Search. "
              "This cycle ensures that users can contribute their creative work, enjoy content from others, "
              "and efficiently find videos of interest. The platform is designed to be user-friendly, "
              "accessible across devices, and supportive of a collaborative environment where video content "
              "can be shared and appreciated by a broad audience.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Conclusion", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "UnicornTech is more than just a video upload service; it is a community-driven platform "
              "that encourages creativity, sharing, and discovery. By following the simple steps outlined "
              "above, users can fully engage with the platform—uploading their own short videos, watching "
              "content from others, and searching efficiently for specific titles. This structured approach "
              "ensures that UnicornTech remains a reliable and enjoyable space for video enthusiasts.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
