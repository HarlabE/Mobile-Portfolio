import 'package:flutter/material.dart';
import 'package:portfolio/theme.dart';
import 'package:portfolio/theme_provider.dart';
import 'package:provider/provider.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text('About', style: TextStyle(fontSize: 20)),
            SizedBox(height: 5),
          ],
        ),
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
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 100,
                backgroundImage: AssetImage('assets/me.jpg'),
              ),
              const SizedBox(height: 16),
              const Text(
                "Olagunju Ganiyu",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Software Developer",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              const Text(
                "I'm Ganiyu, a software developer with a deep love for problem-solving and clean architecture. My journey began with curiosity and a keyboard — and has grown into a career focused on building reliable, user-centered applications.",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                "I specialize in:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const BulletList(
                items: [
                  "Mobile Development with Flutter",
                  "Frontend development using modern frameworks like React, Nextjs and Tailwindcss",
                  "Backend engineering with Node.js",
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                "Beyond the code, I value collaboration,voluteering to reasonable events, continuous learning, and delivering solutions that make a difference. Whether I'm working solo or as part of a team, I bring clarity, commitment, and creativity to every project.",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                "When I'm not coding, you’ll find me exploring new tech trends, mentoring beginners, or sketching out ideas for my next side project.",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BulletList extends StatelessWidget {
  final List<String> items;

  const BulletList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items
          .map(
            (item) => Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("• ", style: TextStyle(fontSize: 16)),
                Expanded(
                  child: Text(item, style: const TextStyle(fontSize: 16)),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}
