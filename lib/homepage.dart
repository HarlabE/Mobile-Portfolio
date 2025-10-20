import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portfolio/about.dart';
import 'package:portfolio/contact.dart';
import 'package:portfolio/home.dart';
import 'package:portfolio/skills.dart';
import 'package:portfolio/theme.dart';
import 'package:portfolio/theme_provider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool initialvalue = false;
  @override
  Widget build(BuildContext context) {
    Widget content = Home();
    return Scaffold(
      appBar: AppBar(
        title: Text('Olagunju Ganiyu'),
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
      body: content,
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              padding: EdgeInsetsGeometry.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.6),
                    Colors.white,
                  ],
                  begin: Alignment.center,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      " Olagunju Ganiyu",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Software developer",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              title: Center(
                child: Text(
                  'About',
                  style: GoogleFonts.agbalumo(
                    fontSize: 20,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => AboutPage()));
              },
              titleAlignment: ListTileTitleAlignment.center,
            ),
            ListTile(
              title: Center(
                child: Text(
                  'Skills',
                  style: GoogleFonts.agbalumo(
                    fontSize: 20,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => SkillsPage()));
              },
              titleAlignment: ListTileTitleAlignment.center,
            ),
            ListTile(
              title: Center(
                child: Text(
                  'Contact',
                  style: GoogleFonts.agbalumo(
                    fontSize: 20,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => ContactPage()));
              },
              titleAlignment: ListTileTitleAlignment.center,
            ),
          ],
        ),
      ),
    );
  }
}
