import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/theme.dart';
import 'package:portfolio/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  final String phoneNumber = '+2348125689056';
  final String emailAddress = 'olagunjuayodeleganiyu@gmail.com';

  final Map<String, String> socialLinks = const {
    'GitHub': 'https://github.com/HarlabE',
    'LinkedIn': 'https://www.linkedin.com/in/ganiyu-olagunju-537312245',
    'Twitter': 'https://x.com/G_u_n_j_u',
  };

  final Map<String, IconData> socialIcons = const {
    'GitHub': Icons.code,
    'LinkedIn': Icons.business,
    'Twitter': Icons.chat,
  };

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  Future<void> _launchEmail(String email) async {
    final uri = Uri(scheme: 'mailto', path: email);
    if (!await launchUrl(uri)) {
      throw 'Could not launch email';
    }
  }

  Future<void> _launchPhone(String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    if (!await launchUrl(uri)) {
      throw 'Could not launch phone';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Me'),
        centerTitle: true,
        actions: [
          Row(
            children: [
              Icon(
                Provider.of<ThemeProvider>(context).themeData == darkMode
                    ? Icons.dark_mode
                    : Icons.light_mode,
              ),
              Switch(
                value:
                    Provider.of<ThemeProvider>(context).themeData == darkMode,
                onChanged: (value) {
                  Provider.of<ThemeProvider>(
                    context,
                    listen: false,
                  ).toggleTheme();
                },
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 16.0),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.,
          children: [
            Text(
              'Let’s connect!',
              style: GoogleFonts.agbalumo(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () => _launchPhone(phoneNumber),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.phone,
                    size: 28,
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                  const SizedBox(width: 12),
                  Text(phoneNumber, style: const TextStyle(fontSize: 18)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Email
            GestureDetector(
              onTap: () => _launchEmail(emailAddress),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.email,
                    size: 28,
                    color: Theme.of(context).colorScheme.onSecondary,
                  ),
                  const SizedBox(width: 12),
                  Text(emailAddress, style: const TextStyle(fontSize: 18)),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const SizedBox(height: 24),
            Wrap(
              spacing: 32,
              runSpacing: 24,
              alignment: WrapAlignment.center,
              children: socialLinks.entries.map((entry) {
                final platform = entry.key;
                final url = entry.value;
                final icon = socialIcons[platform] ?? Icons.link;

                return GestureDetector(
                  onTap: () => _launchURL(url),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.blueGrey.shade100,
                        child: Icon(icon, size: 30, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      Text(platform, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
