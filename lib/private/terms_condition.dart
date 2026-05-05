import 'package:flutter/material.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Terms of Service")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Terms of Service",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "Please read these Terms of Service carefully before accessing our application and website. "
              "Our Terms of Service may change from time to time. Please check regularly to ensure you have read the updated version.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Acceptance of Terms", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "By accessing and using our application and website, you signify your acceptance of our policy and Terms of Service. "
              "If you do not agree, please do not use our services.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Who May Use Our Services", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Our Terms of Service governs the relationship between Unicorn Services (entertainmentcom.site) and its users who access or use the products and services provided.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Users' Obligations", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "You agree to use Unicorn Services only for purposes permitted by our Terms of Service and applicable laws. "
              "Our tools are designed to help you upload and share videos publicly, including those you create and own. "
              "We reserve the right to refuse service if you infringe upon others' privacy or material.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Trademark and Copyright", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Unicorn Services is our trademark and must be used only in relation to our services. "
              "Users are responsible for ensuring they have the legal right to the content they upload. "
              "Uploaded videos are for personal, non-commercial sharing purposes on this platform.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Use License", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "We grant Users permission to upload content for personal, non-commercial sharing and viewing only on this platform. "
              "You may not alter, distribute, or use the content for commercial purposes.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Privacy", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Unicorn Services runs in compliance with principles to ensure confidentiality of personal information without disclosure to third parties.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Disclaimer", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "The content and materials on Unicorn Services are provided 'as is'. Unicorn Services makes no warranties, expressed or implied, "
              "and disclaims all other warranties including merchantability or fitness for a particular purpose.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Modifications", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "These Terms of Service may be amended at any time. You are responsible for reading the updated terms each time you use our services.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Privacy Policy", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Users may visit Unicorn Services anonymously. We never record identification information unless voluntarily submitted. "
              "We accept advertisements to support research and development, but they only compile non-personal information.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
