import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Privacy Policy")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Privacy Policy",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              "Please take a moment to familiarize yourself with our privacy practices and contact us if you have any questions.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Personal Identification Information", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "We may collect personal identification information from Users in a variety of ways, including when Users visit our site, fill out a form, or engage with other activities, services, features, or resources we make available. "
              "Users may visit our Site anonymously. We will collect personal identification information only if voluntarily submitted. "
              "Users can always refuse to supply such information, but this may prevent them from engaging in certain Site-related activities.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Non-Personal Identification Information", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "We may collect non-personal identification information whenever Users interact with our Site. "
              "This may include browser name, type of computer, operating system, Internet service provider, and other similar technical information.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Web Browser Cookies", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Our Site may use cookies to enhance User experience. Cookies allow servers to recognize your computer and compile non-personal information. "
              "Users may choose to refuse cookies, but some parts of the Site may not function properly.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("How We Use Collected Information", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Unicorn Services does not collect, store, or share your data with third parties.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Advertising", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Ads appearing on our site may be delivered by advertising partners who may set cookies. "
              "These cookies compile non-personal information to deliver targeted advertisements. "
              "This privacy policy does not cover the use of cookies by advertisers.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Google Adsense", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Some ads may be served by Google. Google's use of the DART cookie enables it to serve ads based on visits to our Site and other sites. "
              "DART uses non-personally identifiable information and does not track personal details such as name, email, or address. "
              "You may opt out by visiting Google's ad and content network privacy policy.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Changes to This Privacy Policy", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Unicorn Services may update this privacy policy at any time. When we do, we will post a notification on the main page and revise the updated date. "
              "We encourage Users to check this page frequently to stay informed about how we protect personal information.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text("Your Acceptance of These Terms", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "By using this Site, you signify your acceptance of this policy. If you do not agree, please do not use our Site. "
              "Continued use following changes to this policy will be deemed acceptance of those changes.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
