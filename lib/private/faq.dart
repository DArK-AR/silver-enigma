import 'package:flutter/material.dart';

class FAQPage extends StatelessWidget {
  const FAQPage({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = [
      {
        "question": "Is UnicornTech free to use?",
        "answer":
            "Yes. UnicornTech is completely free to use. There are no hidden charges, subscription fees, or premium plans required to upload, watch, or search videos."
      },
      {
        "question": "Do I need to create an account to upload or watch videos?",
        "answer":
            "No. UnicornTech allows users to upload and watch videos without requiring account registration. You can use the platform anonymously."
      },
      {
        "question": "What types of videos can I upload?",
        "answer":
            "You can upload short videos across different niches, including animation, aesthetics, reels, and creative projects. All videos should comply with community guidelines and avoid infringing on others’ rights."
      },
      {
        "question": "How do I watch videos?",
        "answer":
            "Videos appear on the main page with their title, description, and upload timestamp. Simply click on the title row of any video to open and watch it."
      },
      {
        "question": "How can I search for a specific video?",
        "answer":
            "Use the search bar labeled 'Enter video title' on the main page. Type the title or part of the title, and the list will filter to show only matching videos."
      },
      {
        "question": "Does UnicornTech store my personal data?",
        "answer":
            "No. UnicornTech does not collect or store sensitive personal data. You may use the platform anonymously, and only non-personal technical information may be collected for performance and advertising purposes."
      },
      {
        "question": "Is the video quality preserved?",
        "answer":
            "Yes. Videos uploaded to UnicornTech are preserved in their original quality without compression or watermarks."
      },
      {
        "question": "Who can see my uploaded videos?",
        "answer":
            "All uploaded videos are publicly visible on the main page. Other users can watch your videos by clicking on the title row or searching by title."
      },
      {
        "question": "What should I do if I encounter an error?",
        "answer":
            "If you experience any issues while uploading or watching videos, please contact our support team through the 'Report Issue' page or via the provided support email."
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Frequently Asked Questions")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final faq = faqs[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ExpansionTile(
              title: Text(
                faq["question"]!,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    faq["answer"]!,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
